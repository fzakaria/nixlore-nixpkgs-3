From: "meteficha" <meteficha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] GNOME 3.16
Date: Fri, 04 Sep 2015 00:35:41 +0000
Message-ID: <7357.c137611047@nixpkgs.nixlore.dev>
In-Reply-To: <7357@nixpkgs.nixlore.dev>
References: <7357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7357#issuecomment-137611047
X-GitHub-Login: meteficha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that you can't change the profile picture of a user on `gnome-control-center`.  It complains about not finding `/bin/cat`.  If you add a symlink (`ln -s  $(which cat) /bin/cat`), it works.
