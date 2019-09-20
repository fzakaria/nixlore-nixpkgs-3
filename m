From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Add Go 1.13
Date: Fri, 20 Sep 2019 04:48:23 +0000
Message-ID: <68135.c533403931@nixpkgs.nixlore.dev>
In-Reply-To: <68135@nixpkgs.nixlore.dev>
References: <68135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68135#issuecomment-533403931
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've downgraded prometheus and conftest to go 1.12 at https://github.com/c00w/nixpkgs/tree/go1_13_2
At this point I believe all remaining failures (packetbeat, wal-g, and vault) are already broken in master for x64. I'll try to get a run off on aarch64, but I'll need to actually get my raspberry pi build cluster set up.
