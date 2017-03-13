From: "shanemikel" <shanemikel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] DUP: Add a script that "diffs" nix environment generations
Date: Mon, 13 Mar 2017 00:18:08 +0000
Message-ID: <23414.c285990087@nixpkgs.nixlore.dev>
In-Reply-To: <23414@nixpkgs.nixlore.dev>
References: <23414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23414#issuecomment-285990087
X-GitHub-Login: shanemikel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 I've made a pretty big revision to the script's behavior.
It now has options to do log-style diffs and an option to more closely mirror the behavior of the guix command that inspired it.
