From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add textlint rules and plugins
Date: Thu, 04 Apr 2019 19:46:10 +0000
Message-ID: <54443.c480037414@nixpkgs.nixlore.dev>
In-Reply-To: <54443@nixpkgs.nixlore.dev>
References: <54443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54443#issuecomment-480037414
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthew-piziak Yes.

If that doesn't do the trick, `makeWrapper`/`wrapProgram` may be used to add the env to the textlint entrypoint.
