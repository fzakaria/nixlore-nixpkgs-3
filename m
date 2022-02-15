From: "Cloudef" <Cloudef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: Force `doCheck` to be false when we are cross compiling
Date: Tue, 15 Feb 2022 20:35:04 +0000
Message-ID: <33603.c1040766633@nixpkgs.nixlore.dev>
In-Reply-To: <33603@nixpkgs.nixlore.dev>
References: <33603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33603#issuecomment-1040766633
X-GitHub-Login: Cloudef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for commenting on old pr, but I agree with @r-burns, forcing doCheck can be useful in controlled environments like CI, where for example x86_64 system can run a x86 binary.
