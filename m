From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable NetworkManager on the graphical, live installation image
Date: Thu, 23 Oct 2014 22:50:39 +0000
Message-ID: <3433.c60321544@nixpkgs.nixlore.dev>
In-Reply-To: <3433@nixpkgs.nixlore.dev>
References: <3433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3433#issuecomment-60321544
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So wpa_supplicant is pulled in by networkmanager itself. It's usable as usual command line. Start wpa_supplicant, then use wpa_cli.
To stop networkmanager and use wpa_supplicant it's sufficient to `systemctl stop NetworkManager`.
