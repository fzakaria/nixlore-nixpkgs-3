From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] significantly reduce size of bootstrap gcc and binutils
Date: Tue, 06 Mar 2018 20:08:04 +0000
Message-ID: <36383.c370911174@nixpkgs.nixlore.dev>
In-Reply-To: <36383@nixpkgs.nixlore.dev>
References: <36383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36383#issuecomment-370911174
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I guess if we're recompiling GCC anyway, we should as well do it in a way to avoid this conditional: https://github.com/dtzWill/nixpkgs/blob/94f3dc4fdf0c6b32816d67f422d8220e9954c76e/pkgs/stdenv/linux/make-bootstrap-tools.nix#L145
