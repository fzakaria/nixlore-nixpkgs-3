From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple outputs for openssl
Date: Wed, 27 Apr 2016 17:11:45 +0000
Message-ID: <15011.c215152250@nixpkgs.nixlore.dev>
In-Reply-To: <15011@nixpkgs.nixlore.dev>
References: <15011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15011#issuecomment-215152250
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I see what you mean now. This expression (EDIT: siege) isn't using `buildInputs`, so propagation doesn't do anything for you here.
