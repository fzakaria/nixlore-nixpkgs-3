From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make scala versions explicit
Date: Thu, 03 Mar 2016 21:26:44 +0000
Message-ID: <13622.c191971346@nixpkgs.nixlore.dev>
In-Reply-To: <13622@nixpkgs.nixlore.dev>
References: <13622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13622#issuecomment-191971346
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Languages are a bit different because developers want to be able to test their code against different versions of the language, so we keep more versions of them than the usual libraries and programs. That being said most of them only include minor releases. Between all the most common languages, only ocaml and haskell seem to be the outliers and also include various tiny releases (and ruby has a few tiny releases but should probably squashed back to minors).
