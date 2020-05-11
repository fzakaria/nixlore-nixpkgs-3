From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] acme-dns: init at 0.8
Date: Mon, 11 May 2020 10:15:37 +0000
Message-ID: <83474.c626611177@nixpkgs.nixlore.dev>
In-Reply-To: <83474@nixpkgs.nixlore.dev>
References: <83474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83474#issuecomment-626611177
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, also no problem with merging this, if it doesn't complicate the acme module refactor.

@emilazy, could you add some documentation on how to use this to `nixos/modules/security/acme.xml`? Since #86347 we have some documentation on the DNS validation, with `acme-dns` added, we should document it as well.
