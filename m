From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add quodlibet-2.5: GTK+ based music player written in Python
Date: Sat, 18 May 2013 07:15:17 +0000
Message-ID: <481.c18096401@nixpkgs.nixlore.dev>
In-Reply-To: <481@nixpkgs.nixlore.dev>
References: <481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481#issuecomment-18096401
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@coroa: for the purpose of applications, they find them through their private env vars set in the wrapper. There's probably no reason to have the plugins in (user) env, but I suppose you can install them by nix-env as anything else.
