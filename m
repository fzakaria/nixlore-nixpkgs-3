From: "memberbetty" <memberbetty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh: Consider using Apple's source release on darwin
Date: Sat, 01 Jun 2019 08:10:04 +0000
Message-ID: <62353.c497924041@nixpkgs.nixlore.dev>
In-Reply-To: <62353@nixpkgs.nixlore.dev>
References: <62353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62353#issuecomment-497924041
X-GitHub-Login: memberbetty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think such features should be done via `--with-proprietrary-apple-extension-use-keychain` or something that will immediately crash when run on Linux. Or, more in general to make it statically decidable that code is not cross-platform.

Unmodified, I am against this feature request.
