From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustCrate: don't sort link flags
Date: Sat, 28 Mar 2020 15:03:33 +0000
Message-ID: <83379.c605459221@nixpkgs.nixlore.dev>
In-Reply-To: <83379@nixpkgs.nixlore.dev>
References: <83379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83379#issuecomment-605459221
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will open a backport PR for the changes to buildRustCrate that we merged in the last few days/weeks. Those have all been non-destructive improvements/bug fixes that should be fine for inclusion.

I'll wait for #83488 to land as that seems like a good additional candidate. That should hopefully be some time this weekend. Feel free to poke me if it didn't happen.
