From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-maps: add webkitgtk to buildInputs
Date: Sun, 02 Oct 2016 18:30:38 +0000
Message-ID: <19099.c250986821@nixpkgs.nixlore.dev>
In-Reply-To: <19099@nixpkgs.nixlore.dev>
References: <19099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19099#issuecomment-250986821
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, it was trivially to backport to release-16.03: fa2e6fec02084b9cb3d8ff6bfa3179d60dc6cd4b. But on NixOS 16.03, we have gnome-maps 3.18.2 that the tile access issue ("MapQuest: As of July 11, 2016, direct tile access has been discontinued.") But at least the application starts :-)
