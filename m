From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bcc nix expression file syntax error
Date: Fri, 27 Oct 2017 23:14:17 +0000
Message-ID: <30834.c340118889@nixpkgs.nixlore.dev>
In-Reply-To: <30834@nixpkgs.nixlore.dev>
References: <30834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30834#issuecomment-340118889
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is it possible to make nix-env -qc ignore pre versions (e.g. by providing some additional flag to the command)?

AFAIK `nix-env -q` always ignores package priorities. Maybe we should rename unstable Nix to `nix-unstable` so that the pre version does not shadow the stable version: #30880
