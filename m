From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Appending text to the version of package to indicate a variation
Date: Tue, 18 Feb 2014 19:28:57 +0000
Message-ID: <1756.c35423056@nixpkgs.nixlore.dev>
In-Reply-To: <1756@nixpkgs.nixlore.dev>
References: <1756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1756#issuecomment-35423056
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/me thinks it would be nice to have functions available for _both_ variants. On some occasions, I want to add a suffix at the end of the name, like `appendToName` currently does. On other occasions, I want to vary the actual package name, i.e. I want to merge some string between the name and the version number. IMHO, both approaches have their merits, and there is no way to say that one solution is always better than the other one. These things must probably be decided on a case-by-case basis -- only, we don't have a function that can implement the second case easily, do we?
