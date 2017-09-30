From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] samtools: 1.5.0 -> 1.6.0
Date: Sat, 30 Sep 2017 18:08:38 +0000
Message-ID: <29963.c333325909@nixpkgs.nixlore.dev>
In-Reply-To: <29963@nixpkgs.nixlore.dev>
References: <29963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29963#issuecomment-333325909
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using binaries from PATH is the reasonable thing to do for upstream projects, so I don't think that we should patch in absolute paths. Just add the necessary programs to `nativeBuildInputs`.
