From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages_latest.virtualbox is failing to build
Date: Thu, 14 Feb 2019 18:45:32 +0000
Message-ID: <55774.c463744022@nixpkgs.nixlore.dev>
In-Reply-To: <55774@nixpkgs.nixlore.dev>
References: <55774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55774#issuecomment-463744022
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems to be [a known issue](https://forum.manjaro.org/t/kernel-4-20-virtualbox-host-dkms-fails-to-install/69659), and it's solved with VirtualBox 6. Should we close this in favor of #53120?
