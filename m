From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How should we build packages with clang and OpenMP?
Date: Wed, 12 Feb 2020 03:29:33 +0000
Message-ID: <79818.c585009142@nixpkgs.nixlore.dev>
In-Reply-To: <79818@nixpkgs.nixlore.dev>
References: <79818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79818#issuecomment-585009142
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my understanding I'd lean towards including `openmp` in the clang stdenv by default, but someone who actually understands stdenv (or OpenMP) should probably weigh in before making such a drastic change.
