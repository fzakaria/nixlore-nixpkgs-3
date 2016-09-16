From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation: add overrideAttrs function
Date: Fri, 16 Sep 2016 16:27:21 +0000
Message-ID: <18660.r384892@nixpkgs.nixlore.dev>
In-Reply-To: <18660@nixpkgs.nixlore.dev>
References: <18660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18660#pullrequestreview-384892
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

That's an awesome change. I've stumbled upon this several times before, and this also confuses newcomers (especially `buildInputs` vs `nativeBuildInputs`). I'm very much in favor of this (the only possible problem that I can think of may be memory consumption or evaluation performance -- we should probably measure it).

Reviewed-by: abbradar <abbradar@users.noreply.github.com>
