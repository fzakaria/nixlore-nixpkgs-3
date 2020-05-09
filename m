From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add libgccjit
Date: Sat, 09 May 2020 15:47:15 +0000
Message-ID: <87157.c626195300@nixpkgs.nixlore.dev>
In-Reply-To: <87157@nixpkgs.nixlore.dev>
References: <87157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87157#issuecomment-626195300
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now have a working `gccemacs` that I've used to stress test `libgccjit` and all appears to be well so far!

Since this is a no-op cleanup on regular stdenv and just adds the new pkg, I think this is ready to be merged, but I'll defer to @FRidh and/or @jonringer if there's a good time to start Hydra churning away rebuilding-the-world on `staging` again.

Resolves #75288
