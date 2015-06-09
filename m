From: "MasseGuillaume" <MasseGuillaume@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtual box service fail to start
Date: Tue, 09 Jun 2015 14:52:26 +0000
Message-ID: <8246.c110391401@nixpkgs.nixlore.dev>
In-Reply-To: <8246@nixpkgs.nixlore.dev>
References: <8246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8246#issuecomment-110391401
X-GitHub-Login: MasseGuillaume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess I just need to add

```
services.virtualboxGuest.enable = true;
```

EDIT: hum guest is to be install in the guest os, doh.
