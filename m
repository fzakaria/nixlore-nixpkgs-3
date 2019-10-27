From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 54: openexr: 2 advisories
Date: Sun, 27 Oct 2019 16:52:18 +0000
Message-ID: <51460.c546712947@nixpkgs.nixlore.dev>
In-Reply-To: <51460@nixpkgs.nixlore.dev>
References: <51460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51460#issuecomment-546712947
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has released 2.4.0 incorporating the fixes, but they have also changed the CMake setup. I'd leave the package bump to others and try to backport only the relevant security patches to 2.3.0.
