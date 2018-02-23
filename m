From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /etc/os-release is an absolute symlink but should be a relative one for e.g. systemd-nspawn
Date: Fri, 23 Feb 2018 07:52:53 +0000
Message-ID: <28833.c367935704@nixpkgs.nixlore.dev>
In-Reply-To: <28833@nixpkgs.nixlore.dev>
References: <28833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28833#issuecomment-367935704
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@palmeida That's already sufficient I'd say, as I do nothing else in the PR and I tested it's now a regular file with `0440`. Thanks!
