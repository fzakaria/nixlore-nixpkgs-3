From: "sorpaas" <sorpaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild boot fails when xorg-server build script tries to open directories under /var/tmp
Date: Sun, 13 Nov 2016 09:37:58 +0000
Message-ID: <19673.c260175686@nixpkgs.nixlore.dev>
In-Reply-To: <19673@nixpkgs.nixlore.dev>
References: <19673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19673#issuecomment-260175686
X-GitHub-Login: sorpaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just fixed the problem (http://git.that.world/nixpkgs.git/commit/?h=infra&id=02d2655fb9e9c8220c761484f1b0c6861af376d3). Turns out there's 2 more ln-s to be removed.
