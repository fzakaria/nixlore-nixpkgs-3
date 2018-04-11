From: "ChrisJefferson" <ChrisJefferson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gap: 4r8p3 -> 4r8p10
Date: Wed, 11 Apr 2018 12:35:41 +0000
Message-ID: <38754.c380435877@nixpkgs.nixlore.dev>
In-Reply-To: <38754@nixpkgs.nixlore.dev>
References: <38754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38754#issuecomment-380435877
X-GitHub-Login: ChrisJefferson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timokau : I'm saying the behaviour of GAP if you start deleting packages isn't well understood (unfortunately), as we don't test that way often. Certainly some packages could be deleted as they aren't loaded by default, or required by other packages, but we don't have a good list of what those packages are.

I certainly wouldn't delete anything which is auto-loaded by default.
