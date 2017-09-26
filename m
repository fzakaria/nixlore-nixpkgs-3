From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Simple change to `mkDerivation` to make it hard to accidentally get a huge closure
Date: Tue, 26 Sep 2017 22:18:44 +0000
Message-ID: <12898.c332352696@nixpkgs.nixlore.dev>
In-Reply-To: <12898@nixpkgs.nixlore.dev>
References: <12898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12898#issuecomment-332352696
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's an example of adding `cc` to `disallowedRequisites`: https://github.com/NixOS/nixpkgs/commit/c03326445b067dca37ea323d998ffa3d520adb6d
