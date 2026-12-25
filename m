Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798242432;
	b=5G418IIOJOLBSBX8reOKbB9ybtpi9F7G/OU9TNVvfiWFXDev/78witzPpKEiDgq28mM0
	 6pGWG2B78fOvf0zHLKHy7ZN1rXma6izdMsco2eE5jfYZ4f+imHkiYsX4ipTYhs1+ZiHB4
	 KzVlBEjYw/tZU7vT4ZKlPTK+Ha3m6IgkkxENMKYN1voBtXHJznrcQKuol0O1hlbtnLql3
	 KS0jqF94yr1r9FBoMHqnV3PMxGyxlPJUG71DWVWXmoxL5hLIs2GYH2VCIUJ6c/4HsX6r4
	 ABimDioGhW5Q6MW1RHAXbBoTykfDJUGYS95ecjgvmmvOAjDOCswOnYzNlIwEPl7Sozw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798242432;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=e53VC6O7TuRZWNfqzevn9TkgNyt8UhbvL2rgfb84bVI=;
	b=kSAkkiKxFAtVIFXzWsJZb4baSdUb39MleZahIWGqF44XfG8pMxcrnbzVwicdrxPhGIDO
	 90a8Yzi/h4QxyQA89wQRjlT2ulw7QTiknJs/3o56bCD1vpWH9GKhLTL4+elt8vtI/AIXE
	 6GGbIXpuXDixd+icTxHZjEWoi0bUmVtuQnHBRX5khcuGwJB+v/zaQGOaInUgzy9V0Tw1T
	 jCHREhiBKywiWCQx4A3QwHoaLHrcyl5N+ytxBT6PDrZU1bYak+WSHmd5jIWWoQksw+Gh+
	 wHQbI32cXX3eMXHuwlJRMpMYXrQ96x3Wau+GCR7OxQ9HFSXWl5U93t38+eCE+ms/5vA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SWaTtd9S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3F02606A31A
	for <tpm2@lists.linux.dev>; Fri, 25 Dec 2026 23:47:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3F02606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SWaTtd9S
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-681e52d248bso2563391d50.2
        for <tpm2@lists.linux.dev>; Fri, 25 Dec 2026 15:47:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798242431; cv=none;
        d=google.com; s=arc-20260327;
        b=DwU5Dy0cFr8vhKFWZeVIAExQ64H08Ikf9yD4z4CZcB+g1DPtbxFext1BB+o6fheidf
         69u+SqXGfEFs2DevPcics9423Lf6Gy6ioLUvyT80CpZj/UWYCqXBP1NFMjXaRLTpPNiG
         EtSYcEqtaV8GbGuzMtgunl2qsJoXZCVZKMt33gcpi7XtH0qcaIFgX3kTvvgxCTPgxmwb
         eL/uC/+cEOU4D+BSIg/DPZijzU2TS/crEGDCgJ37WkvxzyryZZKllIjDw7+K7D5ma6ne
         4re9egTgCV/YMxqEuBJO8Qz7C0w3YiDn8T0VUgI3on/UeXxRrMT7zVEeXRRffHD1m4Ni
         Ks7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=e53VC6O7TuRZWNfqzevn9TkgNyt8UhbvL2rgfb84bVI=;
        fh=PFK5BRwVnwyxZKyx1wYwmu3IBDeE0v/2V/gDtVcF/48=;
        b=U6u+nSy8EkCurnp+/VNPMrVccvgE1X7GrDA5ZSN0Q+mGI2y5Ahvt4ZMZioQeYK6XE0
         sg67TT3+bK1pC1cTzKRObQJLSl91Gu6tCuj8JdPxzqHkmoogfCNW4feuIXE8HqYK1F+N
         mKl3x1JG6FEhaJvDJFMeqAMVOAdF6p2enQsRfUUuDOS9cSe+/sFs2sFs3uggkP2w+xlu
         DM7I47soNvhLeFe/Xbxd4H5oLKWogH8yP4/ty+ydY9dYS38GoH8pc++scoY8cB0YIB5v
         IJKtl8CX7Ue7nn+UmdFK5AzU70oA8tqac+IUT2QTDYkIQE2DqtqZwJ74/Vh8KcUwdQjW
         Qdaw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798242431; x=1798847231; darn=lists.linux.dev;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=e53VC6O7TuRZWNfqzevn9TkgNyt8UhbvL2rgfb84bVI=;
        b=SWaTtd9SAphWsh6ZWDOGHCsRXXHvmoMG5BhWKl8GpPLKDeYBKKkZzatP9SNXYSGCDI
         ZIes/WFxmyCqjS8kGAVp4UX2oMpCyQtvTmXdBE2XApi+PBKRpH6LV0TYx8xfWPJ6Sp4P
         CDD99GVYHkV1l0YU3y/EiZBteA70EI8+FgVmNccubBVqrsg4rwt1E7WC4Fz8tM+Yj06I
         LWulXnoddU97wNuBPn3kjRmcXI6Jx3GXUpr53cZSqnDzMPNCtsU3Iw6hoyXdR/KCBB7x
         EE/X91Tg0i9tgehMzMH1JXMCgWvAVXWsq42REX7oVXeGP5ggM8xJt4lDXdvwm3l0W/FT
         cpeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798242431; x=1798847231;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e53VC6O7TuRZWNfqzevn9TkgNyt8UhbvL2rgfb84bVI=;
        b=U/IA9/+2tl8RNHm+IeU2XE6EarhjEn81cDD+oWddr+lDAjhnbq+1ejLvN/V/A2q0Oh
         QSv9TLw3+pz1uD8ppWU+xcbTkX6Zmmg+3CfobFwI4DH5TCZLtrmoh84KlZSWSDc360nD
         FZ+/oNtS93vg8iqBal6ddmz84wSj1dIO7VBktzgiFocuVqmjwKHdFTQ4VETBu7zM8JMH
         6rv8Vo9kuXYrEMLaK+TAVM9nIAvfp/h4IOzyZVrQi9Vo1luHcO5xW5SlLi+RPJZXvcBA
         VFQAE0eV+nI06bqn+pcacXnFiwrr80waoRuPshNQRaFYUPQgs6e3EtDKjDaEPCEFXlCr
         K/lA==
X-Gm-Message-State: AB4q+uF7I3dJ0AjzkrJenI8hCF80DWUUyrNeEaP0nqJtIn9xhzmFq0/D
	O/plz/nKHXJbtA2Q2VDyl9R2IRZdDU5sriqNyNgEbCo9NtmpO6mgr1oWm/gU1sOIXeBL/s1O+dq
	ZMLEVsNuVf/+nRS49LzOYwkp8kQw2DF3191en
X-Gm-Gg: AZFdTZdiiYEeTiC3AcbEvy1eKAzIeG6ohT5bNS5tWWTrDHjJYJN6+jVCNmXQSJ4MAa4
	980FX3x1jGzdCXel9WG6EM4UYIozG3zduiux5xvFUM1wn/kSmp31Sa55rCIQCfK4Nv+CMVeHoSJ
	1ZSNbMFIC7RaKKCLk6Ti1GqmSsvRF0Dm3KACb7efEoWlfktAb+ff5RphAvV6Ojfqe+FrO+brGmG
	8COmYdGoEScEAKQNWmGDcZP8YrPt5qIEyD/pt7QFVbbflICDC3Lbrkqq/M20z3z8BBq9Grg1u3n
	2LxTBe1cZF77BdQQzKfSxuDp7HqFZPcDF8rIrCvXSiNeXvSkqFgX9hwDUY5LEvUoAJEsHahA8ZQ
	eW8c2VmPGxtNsyLIQJZcInYFhDYj34a2grblICiwdjn9QgS8YTBVz0Xhk7r2O2dcxoXHPS70Ef1
	h95nQU
X-Received: by 2002:a05:690e:4007:b0:67e:98f7:267 with SMTP id
 956f58d0204a3-6820eb218f5mr2978966d50.37.1798242430795; Fri, 25 Dec 2026
 15:47:10 -0800 (PST)
X-Mailing-List: tpm2@lists.linux.dev
List-Id: <tpm2.lists.linux.dev>
List-Post: <mailto:tpm2@lists.linux.dev>
List-Help: <mailto:tpm2+help@lists.linux.dev>
List-Subscribe: <mailto:tpm2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:tpm2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:tpm2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: William Roberts <bill.c.roberts@gmail.com>
Date: Fri, 25 Dec 2026 17:46:58 -0600
X-Gm-Features: Aa3M54qpbk8qt4Rx52Ds8chGhWDyD4jxhMewoWE00DjqePO5mYSBhPf2wZPJoEo
Message-ID: <CAFftDdpgtzonhNyOhCuTkd5Moo6+86aHFhRgoctnmB37oxGBsQ@mail.gmail.com>
Subject: [RELEASE CANDIDATE] tpm2-pkcs11: 1.11.0-rc0
To: tpm2@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

I would like to announce the release of tpm2-pkcs11 release candidate
version 1.11.0-rc0.

The release can be found here:
  - https://github.com/tpm2-software/tpm2-pkcs11/releases/tag/1.11.0-rc0

I will be omitting the changelog from this email since it's part of
the release for now on.

Thanks,
Bill
