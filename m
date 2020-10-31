From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p7zip: remove non-free RAR support
Date: Sat, 31 Oct 2020 05:39:49 +0000
Message-ID: <85780.c719888347@nixpkgs.nixlore.dev>
In-Reply-To: <85780@nixpkgs.nixlore.dev>
References: <85780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85780#issuecomment-719888347
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The license of the relevant code is non‐free (see the Fedora wiki page I linked in the original post for corroboration; Debian also regards it as non‐free), but the package was marked as free; the two possible resolutions were to adjust the license of the package, or to remove the non‐free functionality. I adopted for the latter, as I prefer to run free software and it is the approach adopted by the other distributions I checked. #85782 later reintroduced the functionality behind an option, so you can still use it if you wish (though as p7zip has been essentially unmaintained for years and had multiple unaddressed security vulnerabilities at the time of this PR, I would advise against it).

There is no suggestion that nixpkgs itself is or was in violation of the license (beyond previously misrepresenting it); nixpkgs has plenty of packages marked as `unfree` or `unfreeRedistributable` that pose no legal issue. Please let me know if you need anything more about software licensing explained, though I likely won’t bother if you keep up the pejoratives.
