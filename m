From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pympress: init at 1.2.0
Date: Wed, 02 Oct 2019 18:30:18 +0000
Message-ID: <62137.c537622071@nixpkgs.nixlore.dev>
In-Reply-To: <62137@nixpkgs.nixlore.dev>
References: <62137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62137#issuecomment-537622071
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar is there an elegant way to do a patch file with a dynamic path? Not sure how to point to `${vlc}` without hardcoding the incredibly fragile `"/nix/store/1yy8jfyij1f8l7hhnxl2qvavdh2vmcl2-vlc-3.0.6"`

As for `find_library`, maybe I'm wrong but https://github.com/NixOS/nixpkgs/issues/25763#issuecomment-301298234 makes me think that this function is more-or-less broken on NixOS.
