From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] googleearth: 6.0.3.2197 -> 7.1.4.1529
Date: Tue, 30 Aug 2016 22:09:15 +0000
Message-ID: <18115.c243597406@nixpkgs.nixlore.dev>
In-Reply-To: <18115@nixpkgs.nixlore.dev>
References: <18115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18115#issuecomment-243597406
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The UI boots up for me but instantly crashes with

```
[0830/220700:ERROR:nss_ocsp.cc(581)] No URLRequestContext for OCSP handler.


Another crash happened while handling crash!
```

I'm on the current nixpkgs master on x86-64.
