From: "Mounium" <Mounium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3 improvements
Date: Mon, 03 Apr 2017 16:37:47 +0000
Message-ID: <247.c291199324@nixpkgs.nixlore.dev>
In-Reply-To: <247@nixpkgs.nixlore.dev>
References: <247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247#issuecomment-291199324
X-GitHub-Login: Mounium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Strangely the profile link's have correct timestamps, but I see that the profiles themselves point to nix-store entries... Then maybe some temporary folder should be created (by copying the current profile) in which everything is modifyed to have the same timestamp as the profile link itself? Although I think it isn't 
 only a gnome problem
