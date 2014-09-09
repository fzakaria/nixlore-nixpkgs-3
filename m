From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing icons in Ekiga
Date: Tue, 09 Sep 2014 21:30:27 +0000
Message-ID: <4015.c55038971@nixpkgs.nixlore.dev>
In-Reply-To: <4015@nixpkgs.nixlore.dev>
References: <4015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4015#issuecomment-55038971
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

$ grep icon /nix/store/s7pmshx557cf67s1bdhsznr9f4ljhyqg-ekiga-4.0.1/bin/ekiga
export XDG_DATA_DIRS=/nix/store/6fmxp07xi8mdpb5b2iidl3jnnqrnhc8i-cups-1.5.4/share:/nix/store/9ms55p76ffs8rq2gqijgsacw23q3bncd-gnome-icon-theme-symbolic-3.10.1/share:/nix/store/y2z9kayk4x1517zh4m6cls2sb8545dym-hicolor-icon-theme-0.13/share:/nix/store/9xlr2y31mzi47kcf90qxnq2slhxviy0i-gnome-icon-theme-3.10.0/share:/nix/store/w83zdqsflrfi4jvbdk1nqnjw08s68c09-evolution-data-server-3.10.4/share/gsettings-schemas/evolution-data-server-3.10.4${XDG_DATA_DIRS:+:}$XDG_DATA_DIRS
