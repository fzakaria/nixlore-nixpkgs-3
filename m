From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit: doesn't update when modifying rev
Date: Fri, 01 Jul 2016 15:08:43 +0000
Message-ID: <16645.c229971668@nixpkgs.nixlore.dev>
In-Reply-To: <16645@nixpkgs.nixlore.dev>
References: <16645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16645#issuecomment-229971668
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To put it differently, this is expected behavior and is what allows us to swap out fixed-output derivations produced in one manner with ones produced differently. At the same time it isn't very user-friendly but I'm not sure there's a good universal answer for it. `fetchFromGitHub` just incorporates some of the source data into the name to make things rebuild as needed, but that isn't always feasible.
