From: "ryantrinkle" <ryantrinkle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cc-wrapper: improve response file parsing speed
Date: Fri, 30 Jun 2017 20:24:32 +0000
Message-ID: <26974.c312364972@nixpkgs.nixlore.dev>
In-Reply-To: <26974@nixpkgs.nixlore.dev>
References: <26974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26974#issuecomment-312364972
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej I have no complaint if you'd rather use your code.  My goal was just to solve the issue while keeping the code, dependencies, and bootstrapping logic as simple as possible.  I'm not familiar enough with C++'s toolchain to know whether it would present any difficulties.  I did have to restrain myself from trying to do it in Haskell, though—attoparsec would've made this quite a bit nicer!

BTW, the file I've been testing with is [responsefile.txt](https://github.com/NixOS/nixpkgs/files/1116415/responsefile.txt).
