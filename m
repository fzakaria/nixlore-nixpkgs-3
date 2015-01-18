From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Enable /etc/rc.local compatibility via systemd
Date: Sun, 18 Jan 2015 10:36:10 +0000
Message-ID: <5819.c70403238@nixpkgs.nixlore.dev>
In-Reply-To: <5819@nixpkgs.nixlore.dev>
References: <5819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5819#issuecomment-70403238
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's that I don't see any reason for this service. You can write it at any time by yourself. It's a very classic systemd unit for a script. Adding it to the list of services if very weird from a nixos view point.
