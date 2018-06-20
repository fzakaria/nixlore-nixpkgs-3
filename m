From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-update-source: 0.5.0 -> 0.6.3
Date: Wed, 20 Jun 2018 10:19:50 +0000
Message-ID: <42220.c398700164@nixpkgs.nixlore.dev>
In-Reply-To: <42220@nixpkgs.nixlore.dev>
References: <42220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42220#issuecomment-398700164
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it generates the entire `fetchFromGitHub` block. Doing otherwise would require a whole lot of cleverness for no particular benefit (if it's automated, why does it matter that it's repetitious?)
