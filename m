From: "lo1tuma" <lo1tuma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs-10_x: 10.9.0 -> 10.11.0
Date: Fri, 21 Sep 2018 09:49:39 +0000
Message-ID: <47107.c423478279@nixpkgs.nixlore.dev>
In-Reply-To: <47107@nixpkgs.nixlore.dev>
References: <47107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47107#issuecomment-423478279
X-GitHub-Login: lo1tuma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changelog of nodejs ~~10.11~~ 10.10 says it depends on libuv 1.23 which hasn’t landed yet in nixpkgs `master` but is already in `staging`. Should we wait until libuv 1.23 lands in `master`?
