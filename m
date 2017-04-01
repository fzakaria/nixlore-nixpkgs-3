From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] FreeType 2.7.1 and Fontconfig defaults
Date: Sat, 01 Apr 2017 19:59:23 +0000
Message-ID: <23819.c290943583@nixpkgs.nixlore.dev>
In-Reply-To: <23819@nixpkgs.nixlore.dev>
References: <23819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23819#issuecomment-290943583
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij Using `unifont:size=12:antialias=false:hinting=false` fixes the problem for me, could you confirm that it works for you? I suspect this is related to changes to the FreeType interpreter. I don't see why bitmap fonts should use hinting anyway. If this solves the problem for you, I will add a rule to our Fontconfig settings for Unifont.
