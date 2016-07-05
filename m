From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: don't use shell wrapper for env binary, this breaks shebangs
Date: Tue, 05 Jul 2016 22:41:11 +0000
Message-ID: <16733.c230623717@nixpkgs.nixlore.dev>
In-Reply-To: <16733@nixpkgs.nixlore.dev>
References: <16733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16733#issuecomment-230623717
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not make env a symlink to the coreutil binary?
