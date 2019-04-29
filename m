From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discover: init at 5.15.3
Date: Mon, 29 Apr 2019 07:19:05 +0000
Message-ID: <34756.c487474203@nixpkgs.nixlore.dev>
In-Reply-To: <34756@nixpkgs.nixlore.dev>
References: <34756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34756#issuecomment-487474203
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using somewhat different tree[1] I can run this and successfully installed a flatpak app "kstars" and it runs successfully!

[1]
No clue if any of this matters, but JIC:
* 5.15.4 (https://github.com/NixOS/nixpkgs/pull/57520#issuecomment-480420357 I guess) 
* newer (dev) flatpak (needs new user and such), and enabled nixos flatpak service
* I have misc flatpak remotes from gnome and kde (although TBH they generally haven't worked well for me, but dunno)

Anyway! This seems good--it's a bit unpolished UI experience that seems generally not always handling gracefully some of the details of our environment.  Anyway I think that's arguably upstream issue and our portion of it can be iterated on IMO.

Didn't have the courage to see what happens if I install things like cursors or themes O:).
