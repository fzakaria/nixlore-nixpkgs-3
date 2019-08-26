From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: Switch to lib.makeScope for `overrideScope` support
Date: Mon, 26 Aug 2019 15:54:24 +0000
Message-ID: <67422.c524916675@nixpkgs.nixlore.dev>
In-Reply-To: <67422@nixpkgs.nixlore.dev>
References: <67422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67422#issuecomment-524916675
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil in applications, there's a lot more freedom to change python versions, because there's a good guarantee that that the python packages will be wrapped and isolated from other python packages. A common example is the [aws-sam-cli package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/aws-sam-cli/default.nix). 
However, I think your scope example is a lot more concise than the aws-sam-cli/override example :) :+1:
