From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hostapd: use WPA2 instead of WPA1 by default
Date: Thu, 28 Jun 2018 06:57:47 +0000
Message-ID: <42709.c400932479@nixpkgs.nixlore.dev>
In-Reply-To: <42709@nixpkgs.nixlore.dev>
References: <42709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42709#issuecomment-400932479
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a good change, thanks!

Could you also add a release note (https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-1809.xml) as this would potentially be breaking existing setups relying on WPA.
