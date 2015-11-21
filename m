From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "sassc" fails to build on pure-darwin: `ld: library not found for -lstdc++`
Date: Sat, 21 Nov 2015 23:03:19 +0000
Message-ID: <10595.c158689373@nixpkgs.nixlore.dev>
In-Reply-To: <10595@nixpkgs.nixlore.dev>
References: <10595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10595#issuecomment-158689373
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I _think_ that's because `-lstdc++` should just be `-lc++`.
