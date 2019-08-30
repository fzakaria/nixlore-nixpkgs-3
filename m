From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redis: disable transparent huge pages (TLP) before starting Redis
Date: Fri, 30 Aug 2019 14:52:38 +0000
Message-ID: <67768.c526632128@nixpkgs.nixlore.dev>
In-Reply-To: <67768@nixpkgs.nixlore.dev>
References: <67768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67768#issuecomment-526632128
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes sense for Redis but I don't like that we're setting options with system-wide implications in the redis systemd unit.
