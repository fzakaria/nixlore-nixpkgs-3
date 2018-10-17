From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Let folks try xi-editor (`xi-core`) and various front-ends.
Date: Wed, 17 Oct 2018 10:50:07 +0000
Message-ID: <48593.c430581757@nixpkgs.nixlore.dev>
In-Reply-To: <48593@nixpkgs.nixlore.dev>
References: <48593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48593#issuecomment-430581757
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 the overlay at https://github.com/NixOS/nixpkgs/issues/38231#issuecomment-427568905 works for me to install/run oni. The only problem is if you configure vim with nix, then oni won't get wrapped.
If it's that bad, maybe xi-frontends should go to NUR meanwhile.
