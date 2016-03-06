From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guitarix: 0.33 -> 0.34
Date: Sun, 06 Mar 2016 19:49:27 +0000
Message-ID: <13660.c192973714@nixpkgs.nixlore.dev>
In-Reply-To: <13660@nixpkgs.nixlore.dev>
References: <13660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13660#issuecomment-192973714
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Guitarix currently has a hard dependency on webkitgtk-2.4 in 0.34, but in the next release it will be an optional feature that can be disabled and I would recommend doing so.

related issue: https://github.com/NixOS/nixpkgs/issues/12023
