From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add updateScript passhru to packages hosted on GNOME servers
Date: Thu, 25 Apr 2019 05:58:17 +0000
Message-ID: <36150.c486530244@nixpkgs.nixlore.dev>
In-Reply-To: <36150@nixpkgs.nixlore.dev>
References: <36150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36150#issuecomment-486530244
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the source is `mirror://gnome/sources/${pname}/${stdenv.lib.versions.majorMinor version}/${pname}-${version}.tar.xz` for pretty much all gnome packages shouldn't we make a function for that?
