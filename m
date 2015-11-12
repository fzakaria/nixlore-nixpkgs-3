From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Neverwinter Nights: add the game
Date: Thu, 12 Nov 2015 07:25:34 +0000
Message-ID: <10981.c156022649@nixpkgs.nixlore.dev>
In-Reply-To: <10981@nixpkgs.nixlore.dev>
References: <10981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10981#issuecomment-156022649
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK there's some general opposition against packages needing `requireFile`. I would _personally_ include such packages, as we mark them `unfree` so they don't even appear to be present by default. (Or we could even invent a new flag meaning that automated installation isn't possible.) IIRC some suggested factoring these into a separate repository, as composition is relatively easy, but I haven't noticed anyone creating such.
