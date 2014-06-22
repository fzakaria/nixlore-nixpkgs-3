From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_mass-replace_`license_=3D_"foo"`_with_licenses.=E2=80=A6?=
Date: Sun, 22 Jun 2014 21:11:17 +0000
Message-ID: <2999.c46793097@nixpkgs.nixlore.dev>
In-Reply-To: <2999@nixpkgs.nixlore.dev>
References: <2999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2999#issuecomment-46793097
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. I wonder how tricky it would be to write our own script to check for licenses and spit out the correct attribute from lib/licenses.nix. IMO checking the headers of each file to audit the license is overkill for the sake of setting the metadata attribute, but perhaps we could just check for standard license files and go with that.
