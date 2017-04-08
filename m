From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hy: 0.11.1 -> 0.12.1
Date: Sat, 08 Apr 2017 14:05:49 +0000
Message-ID: <24735.c292720258@nixpkgs.nixlore.dev>
In-Reply-To: <24735@nixpkgs.nixlore.dev>
References: <24735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24735#issuecomment-292720258
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes, just make a pull request against release-17.03 and refer to 106214a7c98bd382b313551f315a2f12d329c056. Usually we just cherry-pick commits from master, but in this case the commit also contains a major version upgrade.
