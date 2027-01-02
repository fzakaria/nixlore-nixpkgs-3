From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: enable zstd support
Date: Sat, 02 Jan 2027 15:26:37 +0000
Message-ID: <543183.c8310147878@nixpkgs.nixlore.dev>
In-Reply-To: <543183@nixpkgs.nixlore.dev>
References: <543183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543183#issuecomment-8310147878
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102152637.JHyJNBzmFxur8SAy3cjUBtMYg6qLiw6ZU_Cnvnao7vo@z>

i put up a fix in https://github.com/NixOS/nixpkgs/pull/610564. sorry, i hadnt tested a full stdenv bootstrap and thought that zstd was already in darwin stdenv and wouldn't need this, but i was wrong.
