From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipmiutil: 3.0.9 -> 3.1.0
Date: Tue, 01 May 2018 13:30:27 +0000
Message-ID: <39761.c385670964@nixpkgs.nixlore.dev>
In-Reply-To: <39761@nixpkgs.nixlore.dev>
References: <39761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39761#issuecomment-385670964
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm Hmmmm. `ipmiutil` prints version if invoked with _no_ flags, but not if invoked with `--version` or `--help`. Should this check be added to the bot?
