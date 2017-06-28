From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Fixup various setuid/setgid permission problems, part 2
Date: Wed, 28 Jun 2017 21:31:29 +0000
Message-ID: <26939.r46974271@nixpkgs.nixlore.dev>
In-Reply-To: <26939@nixpkgs.nixlore.dev>
References: <26939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26939#pullrequestreview-46974271
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I would like to see some additional context in some comments about why the original package does things in a different way (i.e. with permission structures with 4 numbers) and how changing this on all platforms won't break things.
