From: "mornfall" <mornfall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc-4.8.1 build failure on stdenv-updates.
Date: Sun, 27 Oct 2013 18:56:20 +0000
Message-ID: <778.c27176229@nixpkgs.nixlore.dev>
In-Reply-To: <778@nixpkgs.nixlore.dev>
References: <778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/778#issuecomment-27176229
X-GitHub-Login: mornfall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should work now (at least it does for me, nix-build -A gcc48 ~~> /nix/store/x3ihcwksifjzk1nhdbvw7vf39r0v5prr-gcc-wrapper-4.8.2).
