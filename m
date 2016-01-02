From: "ArdaXi" <ArdaXi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] command-not-found: add NIX_AUTO_RUN option, to automatically invoke nix-shell
Date: Sat, 02 Jan 2016 15:06:14 +0000
Message-ID: <12000.c168397949@nixpkgs.nixlore.dev>
In-Reply-To: <12000@nixpkgs.nixlore.dev>
References: <12000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12000#issuecomment-168397949
X-GitHub-Login: ArdaXi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fkz Yes. This behaves the same as `NIX_AUTO_INSTALL`, which only runs if it finds exactly one match.
