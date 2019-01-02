From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces-scripted: fix a container networking bug
Date: Wed, 02 Jan 2019 13:20:02 +0000
Message-ID: <47252.c450861369@nixpkgs.nixlore.dev>
In-Reply-To: <47252@nixpkgs.nixlore.dev>
References: <47252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47252#issuecomment-450861369
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, #50208 was a duplicate of https://github.com/NixOS/nixpkgs/issues/42828, it seems this broke a lot in bridge networking. How should we move forward with this?
