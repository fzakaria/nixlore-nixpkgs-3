From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grip-0.8: indexed grip
Date: Thu, 14 Nov 2019 22:41:32 +0000
Message-ID: <60182.c554115651@nixpkgs.nixlore.dev>
In-Reply-To: <60182@nixpkgs.nixlore.dev>
References: <60182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60182#issuecomment-554115651
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works fine on NixOS and I'm happy with the derivation.

When I build it for Windows with: `nix-build -A pkgsCross.mingwW64.grip-search`, copy `result/bin/*` to Windows 10 and run it, this happens:

![image](https://user-images.githubusercontent.com/5307138/68902262-23e51480-0738-11ea-9901-e89174156ad8.png)

Did you perform other steps?
