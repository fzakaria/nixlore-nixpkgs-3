From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add Chrome's libpdf and pepper flash binary plugins
Date: Thu, 20 Feb 2014 18:34:03 +0000
Message-ID: <1798.c35653491@nixpkgs.nixlore.dev>
In-Reply-To: <1798@nixpkgs.nixlore.dev>
References: <1798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1798#issuecomment-35653491
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, call me picky, but I really don't like the approach of misusing the Firefox wrapper to actually add stuff for Chromium, especially because Chromium itself is already wrapped. So why not add a flag to the input attrset of the Chromium package itself and propagate it through the main derivation?
