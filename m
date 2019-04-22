From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ati_unfree + linux 4.9.x + GNOME3 = Unable to run X server
Date: Mon, 22 Apr 2019 01:24:34 +0000
Message-ID: <49726.c485298313@nixpkgs.nixlore.dev>
In-Reply-To: <49726@nixpkgs.nixlore.dev>
References: <49726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49726#issuecomment-485298313
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On NixOS 19.03.172311.454eea84a75 with Linux 4.9.170, it builds.

I have lightdm and pantheon desktop configured.

I actually get the login screen, but then a black screen with a mouse cursor i can move.

There are some heavy errors in the syslog: [syslog.txt](https://github.com/NixOS/nixpkgs/files/3101827/syslog.txt)
