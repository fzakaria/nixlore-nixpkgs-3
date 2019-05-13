From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Barco clickshare
Date: Mon, 13 May 2019 14:42:15 +0000
Message-ID: <59891.c491851530@nixpkgs.nixlore.dev>
In-Reply-To: <59891@nixpkgs.nixlore.dev>
References: <59891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59891#issuecomment-491851530
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, @flokli, for the review and your suggestions. I updated my branch accordingly. Regarding the group name check, I'm just used to adding lots of assertions to catch any mismatches. I removed it.

I also rebased on current `nixos-unstable` channel and checked the 32bit version.
