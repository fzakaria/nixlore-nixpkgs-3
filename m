From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Z3 dependency for Cryptol REPL users
Date: Sat, 10 Sep 2016 19:12:47 +0000
Message-ID: <18490.c246130212@nixpkgs.nixlore.dev>
In-Reply-To: <18490@nixpkgs.nixlore.dev>
References: <18490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18490#issuecomment-246130212
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's reasonable as well, just thought this might make it slightly-easier for first time users like myself. Happy to close this, thanks for listening.

Another thought (not sure if this is possible): can Haskell packages have separate outputs? If only the REPL binary depends on Z3 and we use `wrapProgram` on the bin output, will the lib output depend on Z3?
