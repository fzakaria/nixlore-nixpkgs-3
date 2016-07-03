From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opendoas: init at 0.3.2 (WIP)
Date: Sun, 03 Jul 2016 09:15:34 +0000
Message-ID: <16667.c230143645@nixpkgs.nixlore.dev>
In-Reply-To: <16667@nixpkgs.nixlore.dev>
References: <16667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16667#issuecomment-230143645
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct. NixOS options cannot be set in nixpkgs packages.

(Remember that nix allows unprivileged users to install software. Better not allow everyone to create setuid binaries accessible to everyone else on the system).
