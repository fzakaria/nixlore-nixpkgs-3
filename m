From: "kampfschlaefer" <kampfschlaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add support for bridged networks in `nixos-container`
Date: Sat, 01 Oct 2016 16:15:36 +0000
Message-ID: <5857.c250920915@nixpkgs.nixlore.dev>
In-Reply-To: <5857@nixpkgs.nixlore.dev>
References: <5857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5857#issuecomment-250920915
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, with #19128 your container device needs could be fulfilled. With that PR its possible to do all the network definition inside the container, allowing for example vlan on top of the veth that the container is given.
