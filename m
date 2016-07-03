From: "prototux" <prototux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PulseAudio: Disable flat volume?
Date: Sun, 03 Jul 2016 07:34:17 +0000
Message-ID: <5632.c230140061@nixpkgs.nixlore.dev>
In-Reply-To: <5632@nixpkgs.nixlore.dev>
References: <5632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5632#issuecomment-230140061
X-GitHub-Login: prototux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PA flat volumes are especially a problem with software that are kind of buggy, like uzbl (where audio jumps to a random volume in some cases). AFAIK, most distros doesn't follow upstream and disable flat volume by default. (Ubuntu, Arch, OpenSUSE, apparently, even Fedora disabled flat volumes) as it is considered a broken-by-design feature.
