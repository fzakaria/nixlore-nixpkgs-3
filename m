From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests: Wait for shell for twice as long (10m)
Date: Sat, 12 Jan 2019 13:52:23 +0000
Message-ID: <53828.c453749287@nixpkgs.nixlore.dev>
In-Reply-To: <53828@nixpkgs.nixlore.dev>
References: <53828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53828#issuecomment-453749287
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`df` actually reported a full disk after reboot. I guess it was some btrfs weirdness, I think there are some issues with space reporting.

Anyways, I think that is unrelated.
