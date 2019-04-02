From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex: rewrite to use FHS userenv
Date: Tue, 02 Apr 2019 03:22:39 +0000
Message-ID: <56565.c478829141@nixpkgs.nixlore.dev>
In-Reply-To: <56565@nixpkgs.nixlore.dev>
References: <56565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56565#issuecomment-478829141
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bachp - Aha, I think I figured it out; 467f0f9f3ace58ef8ee01c75aaeadf6927012190 is only in `staging` and not in `master`, I think. Can you check out this branch (based on `master`), cherry-pick in 467f0f9f3ace58ef8ee01c75aaeadf6927012190, and then try one more time? Sorry for the run-around here!
