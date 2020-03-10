From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoxide: init at 0.2.0
Date: Tue, 10 Mar 2020 22:02:53 +0000
Message-ID: <82282.c597339545@nixpkgs.nixlore.dev>
In-Reply-To: <82282@nixpkgs.nixlore.dev>
References: <82282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82282#issuecomment-597339545
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might want to wait until v0.2.0 is released, which will remove the fish/zsh/bash init scripts (in your `preFixup`) in favor of evaluating the output of a subcommand. It's currently over on the v0.2.0 branch for now.
