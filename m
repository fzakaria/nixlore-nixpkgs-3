From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openscad: fix segmentation fault while rendering
Date: Mon, 21 Apr 2014 17:04:43 +0000
Message-ID: <2329.c40952862@nixpkgs.nixlore.dev>
In-Reply-To: <2329@nixpkgs.nixlore.dev>
References: <2329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2329#issuecomment-40952862
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that after rebuilding my system with the gcc fix (88e531d8dc1d6002cf4b43ebd8c19fbfccc58ae6), OpenSCAD no longer crashes on render. Of course the CGAL update in this pull request is still a good idea (I tested with that).
