From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: make GTK depend on gsettings_desktop_schemas
Date: Sun, 26 Nov 2017 07:32:39 +0000
Message-ID: <31891.c346990101@nixpkgs.nixlore.dev>
In-Reply-To: <31891@nixpkgs.nixlore.dev>
References: <31891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31891#issuecomment-346990101
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I was confused, gsettings is an inherent part of libgio, which is one of glib libraries, which is an inherent dependency of GTK. I'll have to study GTK on NixOS more to be able to review such changes.
