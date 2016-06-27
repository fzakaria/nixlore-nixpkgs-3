From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: package "mfirstuc"
Date: Mon, 27 Jun 2016 12:55:04 +0000
Message-ID: <15829.c228737222@nixpkgs.nixlore.dev>
In-Reply-To: <15829@nixpkgs.nixlore.dev>
References: <15829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15829#issuecomment-228737222
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record: `glossaries` is not in latest unstable channel and therefor the commit introduced in this PR fixes the issue I've reported in #15828 - one can use `nix-shell -I /path/to/nixpkgs/` with checked out unstable and the commit applied.
