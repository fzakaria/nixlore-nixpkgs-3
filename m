From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Creating home happens before /home is mounted
Date: Tue, 24 Feb 2015 16:04:58 +0000
Message-ID: <6481.c75784835@nixpkgs.nixlore.dev>
In-Reply-To: <6481@nixpkgs.nixlore.dev>
References: <6481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6481#issuecomment-75784835
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric That commit really only fixes the case where you change the `home` attribute of a user and re-run `nixos-rebuild`.
