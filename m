From: "asppsa" <asppsa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: fix php-config header file paths
Date: Mon, 24 Apr 2017 10:43:51 +0000
Message-ID: <24648.c296615599@nixpkgs.nixlore.dev>
In-Reply-To: <24648@nixpkgs.nixlore.dev>
References: <24648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24648#issuecomment-296615599
X-GitHub-Login: asppsa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@calbrecht, I think I have solved this now.  I've added a `meta.outputsToInstall` entry so that `nix-env --install` installs both `out` and `dev`.
