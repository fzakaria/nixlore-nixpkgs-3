From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uhd: 3.10.2.0 -> 3.10.3.0
Date: Fri, 02 Feb 2018 19:49:10 +0000
Message-ID: <34434.c362687999@nixpkgs.nixlore.dev>
In-Reply-To: <34434@nixpkgs.nixlore.dev>
References: <34434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34434#issuecomment-362687999
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra can build gnuradio again with pinning boost to 1.65 (https://hydra.nixos.org/build/68382505). I will rebase this PR and revert it back to default boost version (1.66), since nox-review could build it successfully.

CC @fpletz
