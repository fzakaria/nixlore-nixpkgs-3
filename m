From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opam: 1.2.2 -> 2.0.0
Date: Wed, 05 Sep 2018 16:09:40 +0000
Message-ID: <45806.c418788586@nixpkgs.nixlore.dev>
In-Reply-To: <45806@nixpkgs.nixlore.dev>
References: <45806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45806#issuecomment-418788586
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please sort out the case of the `1.2.2.nix` file. Either you think that it is useful to keep it live in `nixpkgs`, in which case you should add an attribute (say `opam_1_2`) that points to it; or you consider that the new version is good for all uses, in which case that file should be removed from the repository.

Notice that thanks to the git history, the old derivation is not lost: it is still possible to access to an old version of `nixpkgs`.
