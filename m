From: "xor-xor" <xor-xor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: build fails for apple core services framework
Date: Wed, 14 Oct 2015 08:25:47 +0000
Message-ID: <9002.c147972218@nixpkgs.nixlore.dev>
In-Reply-To: <9002@nixpkgs.nixlore.dev>
References: <9002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9002#issuecomment-147972218
X-GitHub-Login: xor-xor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mjhoy - what version of XCode / Command Line Tools do you have..? I have similar problem while installing golang (with `nix-env -i go-1.5.1`), which boils down to the same culprit that you have mentioned:

```
cp: cannot stat '/System/Library/Frameworks/CoreFoundation.framework/Headers/CFAttributedString.h': No such file or directory
```

(I'm also on OS X 10.9.5)
