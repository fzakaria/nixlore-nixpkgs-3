From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcmanfm: image thumbnails do not work
Date: Tue, 08 Sep 2015 17:49:35 +0000
Message-ID: <9679.c138646959@nixpkgs.nixlore.dev>
In-Reply-To: <9679@nixpkgs.nixlore.dev>
References: <9679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9679#issuecomment-138646959
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that pcmanfm is not able to generate thumbnails on its own. I stumbled upon https://wiki.archlinux.org/index.php/File_manager_functionality#Thumbnail_previews which suggest that `tumbler` (nixpkgs.xfce.tumbler) needs to be installed. After installing tumbler and adjusting the maximum filesize for images for which thumbnails should be generated it works for me.
