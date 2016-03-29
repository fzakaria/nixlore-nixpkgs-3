From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] gnome3.20: init at 3.20.0
Date: Tue, 29 Mar 2016 12:06:58 +0000
Message-ID: <14290.c202858878@nixpkgs.nixlore.dev>
In-Reply-To: <14290@nixpkgs.nixlore.dev>
References: <14290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14290#issuecomment-202858878
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you expect some reason to keep both gtk+ 3.18 and 3.20? It would seem much easier to just have one `gtk3` and try to fix (potential) problems with apps using the newer version.
