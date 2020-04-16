From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/systemd: don't install home.conf example
Date: Thu, 16 Apr 2020 13:38:24 +0000
Message-ID: <85368.c614658524@nixpkgs.nixlore.dev>
In-Reply-To: <85368@nixpkgs.nixlore.dev>
References: <85368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85368#issuecomment-614658524
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jörg Thalheim <notifications@github.com> writes:

> See also https://github.com/NixOS/nixpkgs/pull/85371

This works, but produces a warning.  If we can do it without the
warning, I think that would be fine for /home.  I still don't think we
need /srv by default.
