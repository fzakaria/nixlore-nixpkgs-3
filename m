From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_11: init at 11.0
Date: Tue, 23 Oct 2018 20:42:22 +0000
Message-ID: <48664.c432411715@nixpkgs.nixlore.dev>
In-Reply-To: <48664@nixpkgs.nixlore.dev>
References: <48664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48664#issuecomment-432411715
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think all those recompilation come from the `stdenv` -> `clangStdEnv` change.

I think this change can be left for a later, independant, update, and leave jit unavailable for the moment. This allows to keep a lower impact for the moment and give opportunity for discussion on those changes.
