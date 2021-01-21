From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [callCabal2nix] copyFile: does not exist (No such file or directory) due to symlink file.
Date: Thu, 21 Jan 2021 11:52:54 +0000
Message-ID: <42550.c764591846@nixpkgs.nixlore.dev>
In-Reply-To: <42550@nixpkgs.nixlore.dev>
References: <42550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42550#issuecomment-764591846
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@viluon Could you provide more details? `stack install` doesn't use the Nix sandbox to build your project and the ghc.nix repo only provides a shell which is likely to just work because it's all pinned. If that shell does break, you should create an issue on that repo and perhaps cross-reference it here.
