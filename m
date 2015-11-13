From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using emacs24WithPackages with overrides
Date: Fri, 13 Nov 2015 10:33:10 +0000
Message-ID: <11004.c156391899@nixpkgs.nixlore.dev>
In-Reply-To: <11004@nixpkgs.nixlore.dev>
References: <11004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11004#issuecomment-156391899
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I see right away `pkgs.emacs24PackagesNgGen` is a function, use `pkgs.emacs24PackagesNg`.
