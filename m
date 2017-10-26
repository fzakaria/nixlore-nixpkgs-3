From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bcc nix expression file syntax error
Date: Thu, 26 Oct 2017 19:07:24 +0000
Message-ID: <30834.c339768098@nixpkgs.nixlore.dev>
In-Reply-To: <30834@nixpkgs.nixlore.dev>
References: <30834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30834#issuecomment-339768098
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your nix is old indeed. It fails to parse a valid string, please update `nix` with `nix-env -u nix` (or all installed packages with `nix-env -u`).
