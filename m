From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/iwd: add `networks` and `interfaces` option
Date: Tue, 25 Feb 2020 19:15:33 +0000
Message-ID: <75800.c591020375@nixpkgs.nixlore.dev>
In-Reply-To: <75800@nixpkgs.nixlore.dev>
References: <75800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75800#issuecomment-591020375
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I didn't find a way to mark an already reviewed PR back as draft, I added a `do no merge` note at the top. I just found a weird issue where `iwd` segfaults when I want to connect to a certain SSID (only reproducible with this SSID) and as I'm running `iwd` with these changes I'd like to make sure first that this is either unrelated or gets fixed by me :)
