From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add Chrome's libpdf and pepper flash binary plugins
Date: Thu, 06 Mar 2014 03:00:40 +0000
Message-ID: <1798.c36820431@nixpkgs.nixlore.dev>
In-Reply-To: <1798@nixpkgs.nixlore.dev>
References: <1798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1798#issuecomment-36820431
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I was referring to the Chromium derivation itself, and split the creation of the wrapper into its own derivation (something like `chromium-bin` for the `libexec` stuff and `chromium` for the browser with the wrapped plugins). But nonetheless, this would end up the same as your first point, which I think is okay as well.
