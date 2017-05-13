From: "alexandergall" <alexandergall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cloud-init: 0.7.6 -> 0.7.9 + module improvements
Date: Sat, 13 May 2017 07:28:56 +0000
Message-ID: <23024.c301231460@nixpkgs.nixlore.dev>
In-Reply-To: <23024@nixpkgs.nixlore.dev>
References: <23024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23024#issuecomment-301231460
X-GitHub-Login: alexandergall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cloud-init` is basically useless without a working `growpart`. Why not fix it right here? @phile314 commented `The growpart support should now work, but is untested`. I tested it and it doesn't work. Is there a policy in this community that a broken dependency must be fixed in a separate PR?
