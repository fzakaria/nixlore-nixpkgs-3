From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yoshimi: 1.4.1 -> 1.5.0
Date: Fri, 03 Mar 2017 10:54:11 +0000
Message-ID: <23339.c283925107@nixpkgs.nixlore.dev>
In-Reply-To: <23339@nixpkgs.nixlore.dev>
References: <23339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23339#issuecomment-283925107
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bennofs reported on IRC that the current version installs to $out/'$out' and that removing -DCMAKE_INSTALL_DATAROOTDIR fixes this (as included in the PR).
