From: "giomf" <giomf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mitos: init at 0.4.0
Date: Sat, 05 Dec 2026 15:45:25 +0000
Message-ID: <576743.rc4811773989@nixpkgs.nixlore.dev>
In-Reply-To: <576743.rc4809533619@nixpkgs.nixlore.dev>
References: <576743@nixpkgs.nixlore.dev> <576743.rc4809533619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576743#discussion_r4811773989
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205154525.qjcxO4zMJm5dOGregI-116YkBfvy-jKXSNaFFMl3c1A@z>

> diff --git a/pkgs/by-name/mi/mitos/package.nix b/pkgs/by-name/mi/mitos/package.nix

Is needed because of: https://github.com/mitos-editor/mitos/issues/869

So yes, only if you need VCS but I would argue that its part of the core features
