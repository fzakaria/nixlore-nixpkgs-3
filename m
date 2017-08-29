From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlmap: 1.0.11 -> 1.1
Date: Tue, 29 Aug 2017 08:52:35 +0000
Message-ID: <28314.c325599166@nixpkgs.nixlore.dev>
In-Reply-To: <28314@nixpkgs.nixlore.dev>
References: <28314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28314#issuecomment-325599166
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ew, this conflicted with 7a6b150f94b, /cc @FRidh & @Mic92.  I resolved now for the other commit, but I mainly didn't want to spend much time resolving conflicts between staging and master that are unrelated to my changes.  There were more conflicts, usually trivial where I went for `fetchPypi` over `fetchurl`.

A couple more complex cases: for mitmproxy I took the version from 27ac74daa586 and not 19183d17ed; for flask-testing I took 9b65bc9649 over d58e1f1c7b (different hashes! so I tested).
