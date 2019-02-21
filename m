From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fltrdr: init at 0.1.0
Date: Thu, 21 Feb 2019 23:03:58 +0000
Message-ID: <56048.c466204363@nixpkgs.nixlore.dev>
In-Reply-To: <56048@nixpkgs.nixlore.dev>
References: <56048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56048#issuecomment-466204363
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why gcc8 as buildInputs? Should this use a `gcc8Stdenv` or ...?

And cmake should be in `nativeBuildInputs`.
