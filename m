From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Don't conflate dependencies in `setup.sh`
Date: Wed, 16 Aug 2017 22:48:00 +0000
Message-ID: <4855.c322920648@nixpkgs.nixlore.dev>
In-Reply-To: <4855@nixpkgs.nixlore.dev>
References: <4855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4855#issuecomment-322920648
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, the original problem (`buildInputs` attribute gets passed to the builder via the `nativeBuildInputs` environment variable) by @edolstra has been solved by #23374 and #10721 for quite a while now. Should it be time to close this and split off the other cross naming issues into separate tickets?
