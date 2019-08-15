From: "MrMebelMan" <MrMebelMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.django-csp: init at 3.5
Date: Thu, 15 Aug 2019 13:31:29 +0000
Message-ID: <64576.c521641618@nixpkgs.nixlore.dev>
In-Reply-To: <64576@nixpkgs.nixlore.dev>
References: <64576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64576#issuecomment-521641618
X-GitHub-Login: MrMebelMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is it `django-csp-nonce` and not `django-csp` in all-packages.nix?

oh... I think i've messed it up when packaging both `django-csp` and `django-csp-nonce`.

Changed to django-csp.
