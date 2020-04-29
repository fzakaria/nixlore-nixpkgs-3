From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs manual TOC lacks language-specific subsections
Date: Wed, 29 Apr 2020 07:55:17 +0000
Message-ID: <85956.c621047969@nixpkgs.nixlore.dev>
In-Reply-To: <85956@nixpkgs.nixlore.dev>
References: <85956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85956#issuecomment-621047969
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Furthermore, 95dfbe2d632b71a72634d2d65e3f738f500ee5ce renamed the Haskell subsection of the manual:

> -# User's Guide to the Haskell Infrastructure
> +# Haskell

This change breaks everyone's expectation that https://nixos.org/nixpkgs/manual/#users-guide-to-the-haskell-infrastructure would be a stable link. :-(
