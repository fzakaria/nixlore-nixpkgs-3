From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: show better progress during nix builds
Date: Mon, 12 Oct 2015 14:24:48 +0000
Message-ID: <8252.c147412533@nixpkgs.nixlore.dev>
In-Reply-To: <8252@nixpkgs.nixlore.dev>
References: <8252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8252#issuecomment-147412533
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@knupfer You could use `-Q` with `nix-env` or `nix-build`.

The linked project has stalled because (as far as I know) changes to have something like the proposed curses UI were rejected on the ML (I wasn't involved in the discussion, just heard about it).
