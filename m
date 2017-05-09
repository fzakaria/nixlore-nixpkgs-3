From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Adding some Jane Street packages at version 0.9 (in progress)
Date: Tue, 09 May 2017 15:22:22 +0000
Message-ID: <25534.c300199473@nixpkgs.nixlore.dev>
In-Reply-To: <25534@nixpkgs.nixlore.dev>
References: <25534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25534#issuecomment-300199473
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK fixed. This was because I was using `buildInputs` instead of `propagatedBuildInputs` for OCaml package dependencies.
