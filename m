From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Plasma5: Use upstream xsession/wayland-session files
Date: Mon, 07 Oct 2019 15:42:35 +0000
Message-ID: <56988.c539075638@nixpkgs.nixlore.dev>
In-Reply-To: <56988@nixpkgs.nixlore.dev>
References: <56988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56988#issuecomment-539075638
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adisbladis It looks like something that `plasma-workspace-5.16.5/bin/startplasmacompositor` calls into isn't wrapped etc.
