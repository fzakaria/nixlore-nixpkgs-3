From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package setup hooks are not run in an overriden derivation for added buildInputs
Date: Mon, 15 Aug 2016 01:39:02 +0000
Message-ID: <17732.c239713450@nixpkgs.nixlore.dev>
In-Reply-To: <17732@nixpkgs.nixlore.dev>
References: <17732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17732#issuecomment-239713450
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `glib gsettings_desktop_schemas` to `nativeBuildInputs` instead, did not cause exporting `GSETTINGS_SCHEMAS_PATH`. Furthermore, even `PERL5LIB` disappared from the output⸮ Wicked. :smiley:
