From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/spacecookie: init
Date: Fri, 06 Dec 2019 21:31:35 +0000
Message-ID: <75103.c562744392@nixpkgs.nixlore.dev>
In-Reply-To: <75103@nixpkgs.nixlore.dev>
References: <75103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75103#issuecomment-562744392
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just noticed, that `spacecookie` is marked broken currently because of `hackage2nix` choosing the wrong dependency versions. That probably should be resolved first, see #75119.
