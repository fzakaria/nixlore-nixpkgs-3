From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer: use libinput over synaptics
Date: Sat, 07 Sep 2019 07:09:24 +0000
Message-ID: <68237.c529081297@nixpkgs.nixlore.dev>
In-Reply-To: <68237@nixpkgs.nixlore.dev>
References: <68237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68237#issuecomment-529081297
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> noticed ofborg not being able to eval because of an assertion, this is to help remedy it

Ahh, that was a pretty sneaky issue.
I think I'll push https://github.com/NixOS/nixpkgs/pull/67305/commits/6b0cc753d84941230e61bbfe52a3e61417055c71 since we've pretty much agreed on that, and I will test the image briefly.
