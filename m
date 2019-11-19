From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Geary got rebuilt after each system upgrade
Date: Tue, 19 Nov 2019 18:40:26 +0000
Message-ID: <73708.c555648636@nixpkgs.nixlore.dev>
In-Reply-To: <73708@nixpkgs.nixlore.dev>
References: <73708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73708#issuecomment-555648636
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This graph shows there hasn't been issues with geary building
* https://hydra.nixos.org/job/nixpkgs/trunk/gnome3.geary.x86_64-linux/all

are you x86_64-linux?

**Edit**: noticed it was broken on aarch64-linux because of libjack2 https://github.com/NixOS/nixpkgs/pull/73779
