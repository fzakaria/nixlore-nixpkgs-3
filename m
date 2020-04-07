From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notmuch: add separate `emacs` output
Date: Tue, 07 Apr 2020 20:36:59 +0000
Message-ID: <84663.r389471075@nixpkgs.nixlore.dev>
In-Reply-To: <84663@nixpkgs.nixlore.dev>
References: <84663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84663#pullrequestreview-389471075
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested the build of it and `nix-store -q --references $(nix-build -A notmuch)` doesn't mention emacs. Great!

Do you know @flokli why it works? This kind of issues have been bothering me since my early days in NixOS so I'm very curios.

Reviewed-by: doronbehar <doronbehar@users.noreply.github.com>
