From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Z3 dependency for Cryptol REPL users
Date: Sat, 10 Sep 2016 19:03:24 +0000
Message-ID: <18490.c246129756@nixpkgs.nixlore.dev>
In-Reply-To: <18490@nixpkgs.nixlore.dev>
References: <18490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18490#issuecomment-246129756
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I am reluctant to make the package depend on Z3 because it's not a hard dependency that users absolutely have to have to use cryptol. IMHO, it's okay for people who want to use Z3 to just make it available in $PATH. Is that not sufficient?
