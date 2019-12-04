From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micropython: init at 1.12
Date: Wed, 04 Dec 2019 23:12:24 +0000
Message-ID: <74964.c561883984@nixpkgs.nixlore.dev>
In-Reply-To: <74964@nixpkgs.nixlore.dev>
References: <74964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74964#issuecomment-561883984
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are pkgconfig and python3 build time only dependencies? Then they belong in `nativeBuildInputs`.

Thanks for the review, python3 and pkgconfig have been added to nativeBuildInputs.
