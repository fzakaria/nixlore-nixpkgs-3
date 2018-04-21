From: "scode" <scode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asciidoctor: remove mathematical from wrapper, fixes #39098
Date: Sat, 21 Apr 2018 19:52:07 +0000
Message-ID: <39293.c383325316@nixpkgs.nixlore.dev>
In-Reply-To: <39293@nixpkgs.nixlore.dev>
References: <39293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39293#issuecomment-383325316
X-GitHub-Login: scode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I'm only a sporadic/light user of asciidoc so I can't speak to what's common. However, while the feature is obviously [useful](https://github.com/asciidoctor/asciidoctor-mathematical), it seems pretty safe to assume that out of the people that might be using asciidoc, there is some subset only who uses that feature.

Given that the package is completely unable to install right now, it seems preferable to unblock the package with a loss of feature than have it remain entirely broken.

Just my two cents.
