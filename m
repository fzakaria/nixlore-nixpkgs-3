From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] up: 0.3.1 -> 0.3.2
Date: Sat, 11 May 2019 18:31:14 +0000
Message-ID: <61281.r236387995@nixpkgs.nixlore.dev>
In-Reply-To: <61281@nixpkgs.nixlore.dev>
References: <61281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61281#pullrequestreview-236387995
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like up uses go modules, would you mind updating it to [`buildGoModule`](https://nixos.org/nixpkgs/manual/#ssec-go-modules)?
