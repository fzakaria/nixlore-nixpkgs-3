From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium doesn't see WideVine component needed by Netflix, even if enabled
Date: Tue, 04 Aug 2015 02:12:41 +0000
Message-ID: <8479.c127456430@nixpkgs.nixlore.dev>
In-Reply-To: <8479@nixpkgs.nixlore.dev>
References: <8479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8479#issuecomment-127456430
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`enableWideVine` only registers the WideVine Pepper plugin, but it seems there are more components involved for getting it to work. And I also have a gut feeling that (one of) this could be NaCl (see also: #8560).

Can anyone confirm that?
