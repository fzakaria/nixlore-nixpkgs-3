From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LXD should have more tools in its path
Date: Sat, 26 Jun 2021 07:17:05 +0000
Message-ID: <31117.c868961058@nixpkgs.nixlore.dev>
In-Reply-To: <31117@nixpkgs.nixlore.dev>
References: <31117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31117#issuecomment-868961058
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some backends I would add additional options rather than just adding all of them. Qemu for example can be quite big (i.e. pulling in x11 and opengl dependencies).
