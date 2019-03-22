From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: update packages
Date: Fri, 22 Mar 2019 22:01:24 +0000
Message-ID: <58131.c475797813@nixpkgs.nixlore.dev>
In-Reply-To: <58131@nixpkgs.nixlore.dev>
References: <58131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58131#issuecomment-475797813
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated with fixes for `convertsystemimages.xsl`:

- Use `type-details/codename` if it exists, falling back to `type-details/api-level`: this results in "Q" rather than "28" for preview images
- Use `<xsl:text>` elements to control whitespace in the output.
