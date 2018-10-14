From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: 14.0.1 -> 14.0.3
Date: Sun, 14 Oct 2018 08:38:31 +0000
Message-ID: <48319.c429607055@nixpkgs.nixlore.dev>
In-Reply-To: <48319@nixpkgs.nixlore.dev>
References: <48319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48319#issuecomment-429607055
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does that mean this is work in progress?

Technically, this PR should work just fine. However, when using Nextcloud, it displays a warning about the code integrity checks failing. This can be disabled in the config, but isn't recommended.

Maybe @flokli has figured out another solution. I would like someone else who is actually using Nextcloud (@eqyiel) to confirm this patch. CC: @schneefux @bachp @globin @fpletz
