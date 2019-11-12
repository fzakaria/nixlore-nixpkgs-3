From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/slim: remove
Date: Tue, 12 Nov 2019 21:02:38 +0000
Message-ID: <73251.c553112869@nixpkgs.nixlore.dev>
In-Reply-To: <73251@nixpkgs.nixlore.dev>
References: <73251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73251#issuecomment-553112869
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, personally I would not remove stuff which still works and isn't maintained anymore. But I can see the point to not ship unmaintained stuff anymore and higher the burden for people to migrate to maintained grounds.

@avnik maybe something like `services.xserver.displayManager.startx.enable` is something for you?
