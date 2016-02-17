From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Curl sources cannot be downloaded
Date: Wed, 17 Feb 2016 06:46:58 +0000
Message-ID: <12816.c185054585@nixpkgs.nixlore.dev>
In-Reply-To: <12816@nixpkgs.nixlore.dev>
References: <12816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12816#issuecomment-185054585
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
curl: (1) Protocol "https" not supported or disabled in libcurl
error: cannot download pkg-config-0.29.tar.gz from any mirror
```

This bug is affecting pkgconfig also as of today 17/02/2016.
Is there a fix for https curl bootstrap in staging yet? Because if not I will look into it. I would say this is high priority now with it happening twice in two weeks and it blocking building unstable.
Thanks.
