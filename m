From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub2: Auto-detect other Linux and Windows installations?
Date: Mon, 20 Apr 2015 07:52:38 +0000
Message-ID: <7406.c94385118@nixpkgs.nixlore.dev>
In-Reply-To: <7406@nixpkgs.nixlore.dev>
References: <7406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7406#issuecomment-94385118
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@therealpxc  You can add persistent ubuntu config: https://help.ubuntu.com/community/Grub2#Custom_Menu_Entries

And in particular it suffices to just "import" the nixos config, you don't have to manually copy-paste the contents: http://www.gnu.org/software/grub/manual/grub.html#configfile
