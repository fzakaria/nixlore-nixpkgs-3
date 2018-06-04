From: "cumber" <cumber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: taffybar-1.0.2: gcc command line is too long because of repeated flags
Date: Mon, 04 Jun 2018 01:29:51 +0000
Message-ID: <40013.c394211318@nixpkgs.nixlore.dev>
In-Reply-To: <40013@nixpkgs.nixlore.dev>
References: <40013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40013#issuecomment-394211318
X-GitHub-Login: cumber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@IvanMalison Ah thanks! That explains it. Setting `crossConfig = true` doesn't help either. :( But maybe I'll wait until more of this hits unstable and try again.
