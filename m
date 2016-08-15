From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redshift: Fix default value of $DISPLAY
Date: Mon, 15 Aug 2016 03:41:20 +0000
Message-ID: <17746.c239723677@nixpkgs.nixlore.dev>
In-Reply-To: <17746@nixpkgs.nixlore.dev>
References: <17746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17746#issuecomment-239723677
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm. any idea why lightdm sets DISPLAY to null? there's also a number of other services that want to know what the display is - it would be good to have a fix that addresses all of them (e.g. by making lightdm not mess with DISPLAY)
