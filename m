From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Breakage due to systemd 242 parsing of \ in ExecStart= & other options
Date: Thu, 27 Jun 2019 13:37:27 +0000
Message-ID: <63533.c506349336@nixpkgs.nixlore.dev>
In-Reply-To: <63533@nixpkgs.nixlore.dev>
References: <63533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63533#issuecomment-506349336
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was just fixed upstream! https://github.com/systemd/systemd/pull/12890

We should backport this to our v242 branch I suppose.
