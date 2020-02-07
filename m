From: "arnoldfarkas" <arnoldfarkas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flower: init at 0.9.3
Date: Fri, 07 Feb 2020 06:23:45 +0000
Message-ID: <79279.c583252283@nixpkgs.nixlore.dev>
In-Reply-To: <79279@nixpkgs.nixlore.dev>
References: <79279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79279#issuecomment-583252283
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the author of qiskit is not me - so I wonder about what is the optimal granularity of PRs: probably when I need to add a package because it is a missing dependency, those packages might go in one PR. The largest number I saw so far was 5, that is probably reasonable - and I am adding test, if only GitHub has not PyPI it then I use GitHub, unless the source cannot be built from there in which case I fetch both: build PyPI and copy test over in the patch phase.  This way I can add tests if those are available.
