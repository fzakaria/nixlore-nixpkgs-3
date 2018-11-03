From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bump version librepcb-unstable: 2018-06-28 -> 2018-10-31
Date: Sat, 03 Nov 2018 12:51:29 +0000
Message-ID: <49559.c435585529@nixpkgs.nixlore.dev>
In-Reply-To: <49559@nixpkgs.nixlore.dev>
References: <49559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49559#issuecomment-435585529
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ikarulus yes if the current version in 18.09 is not fully working then the backport is justified.
You can make another PR targeting `release-18.09` branch and[ cherry-pick the commit](https://nixos.org/nixpkgs/manual/#submitting-changes-stable-release-branches) from this PR
