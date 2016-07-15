From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Font looks different + really bad kerning
Date: Fri, 15 Jul 2016 10:15:58 +0000
Message-ID: <16978.c232914604@nixpkgs.nixlore.dev>
In-Reply-To: <16978@nixpkgs.nixlore.dev>
References: <16978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16978#issuecomment-232914604
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try to remove `/etc/fonts` and `/etc/fonts.tmp` and do a `nixos-rebuild` to see if that improve the situation?
