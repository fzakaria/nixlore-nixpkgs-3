From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sd-image: Increase default firmware partition size
Date: Sun, 18 Aug 2019 22:04:04 +0000
Message-ID: <66850.c522359831@nixpkgs.nixlore.dev>
In-Reply-To: <66850@nixpkgs.nixlore.dev>
References: <66850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66850#issuecomment-522359831
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason it was reduced *that much* is that it is now a raspberry-pi specific firmware partition. Meaning that we could slim it as much as we needed.

There shouldn't be any issues in increasing it as much as needed to fit the firmware partition.
