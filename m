From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: disable socket activation by default
Date: Wed, 21 Dec 2016 00:56:11 +0000
Message-ID: <21303.c268403862@nixpkgs.nixlore.dev>
In-Reply-To: <21303@nixpkgs.nixlore.dev>
References: <21303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21303#issuecomment-268403862
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jgillich I think what you actually want is not to disable socket activation but rather enabling docker daemon on boot, which are too different things. I made a pull request which also brings enable docker live restore (dockerd upgrades without restarting containers): https://github.com/NixOS/nixpkgs/pull/21326
