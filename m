From: "bnikolic" <bnikolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Empy array workaround for native stdenv
Date: Mon, 21 Aug 2017 15:20:38 +0000
Message-ID: <28415.c323772800@nixpkgs.nixlore.dev>
In-Reply-To: <28415@nixpkgs.nixlore.dev>
References: <28415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28415#issuecomment-323772800
X-GitHub-Login: bnikolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. Native stdenv works better (( some way still to go for practical use, as we don't have a native glibc yet so many derivations won't work but that it another matter))

Non-native stdenv also works  -- I've rebuilt a few large packages (emacs etc)
