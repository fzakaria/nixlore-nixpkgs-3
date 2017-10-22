From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to prevent a requireFile derivation from being garbage-collected?
Date: Sun, 22 Oct 2017 16:52:39 +0000
Message-ID: <30609.c338491927@nixpkgs.nixlore.dev>
In-Reply-To: <30609@nixpkgs.nixlore.dev>
References: <30609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30609#issuecomment-338491927
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Its a build-time dependency. Would you then want to store *all* build-time dependencies as well? You can also install this derivation in your profile with `nix-env -i`.
