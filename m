Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798393958;
	b=OAt+juX3dEb4O7n/RPzUT8L5HGXDmWAMgvpbLzflNs+YhUcT5kCNbQJDq4CI/zX0XgxZ
	 8PPUXqQ/jySjYqQMARshreH5y8hOS07B9OtAwtVfQ/4t+BWOiTqnvWh3zJAFNoDUJ1AFC
	 u8jQcBoWJ+NLI7JAMWxUkykR+AFpmh+vE5160KacvfU6QyUHSJ3ZqELN7JqMkRa1lCU5H
	 rb7DrqxHHMep0oelktSNsR1jT0NPd62Bvo5QxjIpxUAoBLQaCCGCOW/JUp4WGyBNub5AY
	 F0EKtWYZSJQWWpAcDikT/YFpBCrUudpAh63ZMUEllL0P5rrIGEDklGysG8VBYUq3/Ww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798393958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=eC8jOBmIk8LhJ/algBqfCUV4+POK7xpCK1/Wsb0WL5E=;
	b=JOmXdqZ0awIpcT62fQPPx9ubDHdwpGYb5zct/gSuqUhbdPZdxqaxl7w/6hHy+eT432s4
	 B1h33re056sigFm23/6GOlGMz1nH+2XGTOMvr3vrWkUsMTYwzcPAro2Lf8CR/NSokvZs6
	 VZ6w6LeXDEACmFbs3hw7TpDEGOvPm30Qm+4m5iiZ2O9e1e20YqPmrXPWVf7a6NLBfRtQK
	 7VEhB3C5WxHLGZnqsM7mN5YumK4hxU0TzNx0Y3Kxi8pXwyQ8vSIY9Lurd1ZYhbLqZVLnM
	 pMVvNr0OEAHF7j61tkJ/VCBU9PMA90Og1zFikLOzPHMbB95LUnsgJi0pQw7EVlFXtzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="NMI/baJf";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B4C1606A31F
	for <tpm2@lists.linux.dev>; Sun, 27 Dec 2026 17:52:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B4C1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NMI/baJf
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b9694f4fa1so3372447b3.2
        for <tpm2@lists.linux.dev>; Sun, 27 Dec 2026 09:52:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798393957; cv=none;
        d=google.com; s=arc-20260327;
        b=QktBNwiDu7WbSfVXHXKvmso1fxROj8fedCx+mc7UY3i9fzMLyM5h2Cp1wmr1c6sxL7
         fsaYm5q154mTcCiK3MHrTqotKI60zZ2tdWHtFO+g9YoPCKHiW/n8GMR5lJre+/DglGWx
         LetLEkjIgO6FWMzITZkZMMxjurt/RvNQ7BSpH9iTUzyYf0moBO0XL7ovdIA0XJyMeYFZ
         a6qLwvs80d4S7+pvD8BmZIl6Q/k2fgU3DQmtlubGi2TVZ9jp+EHw09E8wpBljKj2MOZC
         /N5tIgHSxrxzYrQ3AuGUKWmjZEZInLkkNdP5cTggXIzdBFgpacaKgHwSkwSk8ioqgATv
         hXCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=eC8jOBmIk8LhJ/algBqfCUV4+POK7xpCK1/Wsb0WL5E=;
        fh=PFK5BRwVnwyxZKyx1wYwmu3IBDeE0v/2V/gDtVcF/48=;
        b=L/osez9kqEcEJ3GNWx4EvE9bAJdAc83r6FWJwzeXQNHaMu05EaesEcQCERGc8DZXF2
         EkMREuyzIoNZNn5oRJNGx8Yzld4DBzklJiMlyaQ/MxZIbpr0PYwMTcGxOPefXWZvtRMh
         jWVyWW1HJOa3V3jFdAAivoLp/p0OL+dyKuGRvo7leMQQF3Qcm6Q5z972cPhuxkplvAb1
         piP6fiFRcs5b/PLg17u2ChuJATMOAGCii3Q5BJYfUKZ5i2uTvlK72ir5iXl2DHsGU57q
         g7/fnLW98tfsNTgH9N54rUxUx6IBcvJdvVMHEQ/+qLN/j7QzC5YYuuKuPnOkqxoA2kqr
         Lb8g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798393957; x=1798998757; darn=lists.linux.dev;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=eC8jOBmIk8LhJ/algBqfCUV4+POK7xpCK1/Wsb0WL5E=;
        b=NMI/baJfjL2Opv7GoplPT6/dE5+bLhaLevJ5jwzsFakDJY5d2VkW5Ch35bDDEpQgcA
         l+oqNQG19lgd8QmSwUZxSuZX6S+wVF7pBvXttU9i/4JurBafx1MpYT4xJ3WxIOuBYkfh
         OCD4PKyAnZQ2kQf1JSmggIEkdlxMv5vZcT++Gq7c9ZfNyuxU3hfRUjGO+HBcrgDODuvT
         N1avkpwy+6az8wFA9t+E9rugBho1d/N8vuBZGJ1IDam5+eNuxpKEzVngoYGnqfZHxtn0
         w6vqkUzMpswu1DWTyv4URFfBqYDO3u/12X/H+a2SAPpY28ZoXyD9q7Blrjg8kk4y7xZA
         kZRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798393957; x=1798998757;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eC8jOBmIk8LhJ/algBqfCUV4+POK7xpCK1/Wsb0WL5E=;
        b=x9FRS2aRkPMMI0sHemLVDEL9XkZN0MKkBIqN2vOkPqsJYrnnoCwcCuCEfCb0O4eE7z
         HRFuD8tO1GqepejC0WszabhZ4zG8B6uvwgIBfRB8ycnOzxv+W/0EGLv+2n5RL/fRtLd7
         iXWR8e9FHBX1nIXeq4KpF2PwcYkct3RX3Sa2ZOTl/5HC2BMOELxNz2tC3BDE6jkK1Wv2
         V3WlQMnq4k7jJlB+vr5oWaDRS+6iVQOvK2kVa3HyTydV9cLtZsdpa2URVej+zy0MvDfW
         3afHJ9JLOM+XTo3vLHlNqNU7gHDrjWR24KAG0fyo4jpDwqpH2sqjZmlvv8sePZV1kXrL
         crEw==
X-Gm-Message-State: AB4q+uEWupm7aRS6mBeLerSClJVY9VlOk/LrFyb0e++EX+2sUDJiL1Bb
	SwVeycOpqJIfwXN0x7nDf/j903TkZUESd3stTINCPyQGyLGsPoU7KnCqJbOBtdOwawteurDYUVc
	vS592aYiGAgDrJFiKHQsOOkxGcfy/KYXOaK6n
X-Gm-Gg: AZFdTZc7+z8e05qH+NrA18CWu59Pf+OT2vCkhhD7Ds7hQ8rAIvMupq+n1nj2IXf+nCY
	NY90RHLow+RJJc/JmSgM9F+OrdJUj20apLagPKi7driBHN0d1BpEMaAmi8HCbLWIunL6h7pOg0e
	wauhYwkCvVZ1NF6s3toWrLvkleOnC8L+/UBk9xHzINh9ffay8g/XYjCAw9VcyWqvwSA1B0pV2Ft
	pTsSYK50Dp2rsbN9WuH8iGEBM4d/XfIOfp4rdo6HDmYA5DpHLAkM4JgQetAlXe28mTDvPHvJM4f
	tR7VKqldYrPRl5f5FnWVQQjQQ3V9uEjmXYBBUyh4deyApqOpgKmXEaRRrHC8bJOG7zAzvfzlvea
	AAuttWNAQ1gJ4r4kHdpcLb2nDZvHgnP4xvN3O1FYIn8OPIRcZNkxXB8Ug+d6h
X-Received: by 2002:a05:690e:1c1c:b0:682:3135:e541 with SMTP id
 956f58d0204a3-6823135eb76mr2330975d50.125.1798393957331; Sun, 27 Dec 2026
 09:52:37 -0800 (PST)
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
Date: Sun, 27 Dec 2026 11:52:26 -0600
X-Gm-Features: Aa3M54oAM64E7oiYrxSVGqEZBmEvr8AMgSC4Io4a78Pi_cCLqur2BUotuEacP2M
Message-ID: <CAFftDdqKZ8q1oPtOx8JRMc=__G80Nywnzc4eeHhfRuqTZ8JwkQ@mail.gmail.com>
Subject: [RELEASE CANDIDATE] tpm2-pkcs11: 1.11.0-rc1
To: tpm2@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

I would like to announce the release of tpm2-pkcs11 release candidate
version 1.11.0-rc1. Little unorthodox to follow the rc0 immediately,
but I wanted to get these security fixes into the RC cycle as soon as
possible.

The release can be found here:
  - https://github.com/tpm2-software/tpm2-pkcs11/releases/tag/1.11.0-rc1

Thanks,
Bill
