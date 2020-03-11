From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd: apply .link even when networkd is disabled
Date: Wed, 11 Mar 2020 13:50:35 +0000
Message-ID: <82310.c597646452@nixpkgs.nixlore.dev>
In-Reply-To: <82310@nixpkgs.nixlore.dev>
References: <82310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82310#issuecomment-597646452
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should probably be backported to 20.03, given we don't default to networkd, meaning .link file handling is broken there.

yes and no.   The link files that ship with systemd are still being read by udev afaik;  And I'm not sure how wide-spread link files for non networkd setups are currently as they were broken before anyway...
