From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: geoclue2 keeps restarting
Date: Mon, 19 Nov 2018 21:10:16 +0000
Message-ID: <46746.c440042641@nixpkgs.nixlore.dev>
In-Reply-To: <46746@nixpkgs.nixlore.dev>
References: <46746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46746#issuecomment-440042641
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This suggests you may need to run as root or adjust location permissions: https://github.com/jonls/redshift/issues/445
See also https://wiki.archlinux.org/index.php/redshift#Automatic_location_based_on_GeoClue2
