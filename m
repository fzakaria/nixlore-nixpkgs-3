From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorgserver: 1.17.4 -> 1.18.0
Date: Wed, 20 Jan 2016 20:32:44 +0000
Message-ID: <12420.c173350954@nixpkgs.nixlore.dev>
In-Reply-To: <12420@nixpkgs.nixlore.dev>
References: <12420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12420#issuecomment-173350954
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fglrx is holding this back. We need an override for xserver 1.17 which we can use in os-specific/ati-drivers or we wait until AMD patch fglrx for xserver 1.18 or fglrx is marked as broken.
