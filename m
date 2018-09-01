From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: powershell: Unable to use as a login shell
Date: Sat, 01 Sep 2018 20:31:34 +0000
Message-ID: <45830.c417885259@nixpkgs.nixlore.dev>
In-Reply-To: <45830@nixpkgs.nixlore.dev>
References: <45830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45830#issuecomment-417885259
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`passhtru.shellPath` would need to be defined for `powershell`, see, for example, fish:

https://github.com/NixOS/nixpkgs/blob/03b89e3031bb983fcc59a9f7794157e2e7b67102/pkgs/shells/fish/default.nix#L172-L174
