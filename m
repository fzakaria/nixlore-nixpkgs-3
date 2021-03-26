From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R example fails with ld: library not found for -liconv
Date: Fri, 26 Mar 2021 03:08:22 +0000
Message-ID: <42902.c807903338@nixpkgs.nixlore.dev>
In-Reply-To: <42902@nixpkgs.nixlore.dev>
References: <42902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42902#issuecomment-807903338
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rpearce I'm not specifically familiar, but I get the impression from reading other issues that missing libiconv is a common/general macOS package issue. How recently did you pull master? It looks like your specific case might be fixed in #117559.

If there's a persistent difference between the two systems at the same nixpkgs commit, it's probably worth a new issue. (There may also be a new issue in master--it is fairly common :)
