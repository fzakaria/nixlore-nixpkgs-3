From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] DMD to provide libphobos2.so.x.y
Date: Mon, 14 Jan 2019 13:10:52 +0000
Message-ID: <53886.c453999453@nixpkgs.nixlore.dev>
In-Reply-To: <53886@nixpkgs.nixlore.dev>
References: <53886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53886#issuecomment-453999453
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the build of dub in release-18.09 with https://github.com/NixOS/nixpkgs/pull/53940.
As it is already fixed upstream in newer versions it's no issue on Master.

@tex For this reason please remove your fix for dub and just commit the fix for dmd to Master. It should find it's way to release-18.09 branch too I hope.
