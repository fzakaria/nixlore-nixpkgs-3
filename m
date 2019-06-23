From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix bug. Replace networking.enableIntel2200BGFirmware
Date: Sun, 23 Jun 2019 19:37:29 +0000
Message-ID: <63091.c504780593@nixpkgs.nixlore.dev>
In-Reply-To: <63091@nixpkgs.nixlore.dev>
References: <63091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63091#issuecomment-504780593
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer I think that file is an accidental leftover -- it's no longer included in `module-list.nix` -- and should just be deleted. As far as I can see all relevant files are in the redist blob.
