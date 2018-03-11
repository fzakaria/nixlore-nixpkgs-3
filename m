From: "mt-caret" <mt-caret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] satysfi: init at 2018-03-07
Date: Sun, 11 Mar 2018 11:42:39 +0000
Message-ID: <36428.c372108818@nixpkgs.nixlore.dev>
In-Reply-To: <36428@nixpkgs.nixlore.dev>
References: <36428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36428#issuecomment-372108818
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that's a known issue (https://github.com/gfngfn/SATySFi/issues/17) (and probably one of the reasons why there's no official version out yet). Copying everything from ./dist to ~/.satysfi will fix it, but AFAIK that can't be done at build-time in Nix; I believe SATySFi currently looks for various files in hardcoded paths but that will change in the future.
