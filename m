From: "ktosiek" <ktosiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networkmanager shows virtual interfaces
Date: Sat, 07 Nov 2015 12:51:29 +0000
Message-ID: <7912.c154697964@nixpkgs.nixlore.dev>
In-Reply-To: <7912@nixpkgs.nixlore.dev>
References: <7912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7912#issuecomment-154697964
X-GitHub-Login: ktosiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can still see vboxnet0 in 1.0.6 (and I'm not even sure it's a bug with a sensible fix - I think we should tell NM to hide the interfaces we create ;-)). Looking at https://bugzilla.gnome.org/show_bug.cgi?id=731014 the fix is targeted for NM 1.2
