From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmodsecurity: 3.0.2 -> 3.0.3
Date: Tue, 21 May 2019 21:29:30 +0000
Message-ID: <61825.c494566060@nixpkgs.nixlore.dev>
In-Reply-To: <61825@nixpkgs.nixlore.dev>
References: <61825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61825#issuecomment-494566060
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is faster to build with `enableParallelBuilding = true;`

`doxygen` should be into nativeBuildInputs.
And I think `valgrind` too but I'm not sure how it is used.. Needed for unit tests?
