From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackage.ppx_import: init at 1.1
Date: Mon, 07 Nov 2016 19:49:15 +0000
Message-ID: <20164.c258942519@nixpkgs.nixlore.dev>
In-Reply-To: <20164@nixpkgs.nixlore.dev>
References: <20164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20164#issuecomment-258942519
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/whitequark/ppx_import/blob/master/opam, `ppx_deriving` and `ounit` are listed as necessary for tests only, so it makes sense that these are not needed. I'll update the PR with these removed.
