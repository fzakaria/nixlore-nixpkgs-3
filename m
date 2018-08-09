From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] DataDog Agent v6
Date: Thu, 09 Aug 2018 14:09:57 +0000
Message-ID: <40399.c411771114@nixpkgs.nixlore.dev>
In-Reply-To: <40399@nixpkgs.nixlore.dev>
References: <40399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40399#issuecomment-411771114
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes I made in my branch now cover most of the functionality we're interested in. As for the logging changes and what @FRidh pointed out, those should probably be amended into the `init` commits instead of added on at the end.

@rvl: Do you have some time for the last remaining bits on this, or would you prefer if I opened a separate PR from my branch (of course keeping all your original commits)?

@coretemp @domenkozar Is one of you available for a quick review of my changes?
