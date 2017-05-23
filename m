From: "retrry" <retrry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rust: 1.17
Date: Tue, 23 May 2017 19:53:50 +0000
Message-ID: <26022.c303513132@nixpkgs.nixlore.dev>
In-Reply-To: <26022@nixpkgs.nixlore.dev>
References: <26022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26022#issuecomment-303513132
X-GitHub-Login: retrry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had almost working 1.16 with rustbuild, but I didn't have time to finish.

I copied rustbuild configuration from, I think, Fedora RPM spec file for rustc. The only thing with 1.17 is that, I think, vendored libs are only included in tarball. So you would need to change rustbuild to not use fetchgit when building release version.
