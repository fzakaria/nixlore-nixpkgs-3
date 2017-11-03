From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screen flicker on boot with Nvidia proprietary graphics
Date: Fri, 03 Nov 2017 07:45:45 +0000
Message-ID: <30788.c341638537@nixpkgs.nixlore.dev>
In-Reply-To: <30788@nixpkgs.nixlore.dev>
References: <30788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30788#issuecomment-341638537
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's switchable GPU setup between the one built in CPU and a dedicated nvidia card, right?  I *think* that needs some extra settings, maybe `hardware.bumblebee.enable = true;` or something.
