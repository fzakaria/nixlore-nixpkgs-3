From: "tokengeek" <tokengeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: brightbox-image: Change to use makeBinPath breaks evaluation
Date: Fri, 02 Sep 2016 09:55:51 +0000
Message-ID: <18208.c244334028@nixpkgs.nixlore.dev>
In-Reply-To: <18208@nixpkgs.nixlore.dev>
References: <18208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18208#issuecomment-244334028
X-GitHub-Login: tokengeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also I'm not sure if any of the other expressions changed were similarly affected.

Quickly testing the `google-compute-image.nix` expression appeared to evaluate successfully despite not having `stdenv` as an input.
