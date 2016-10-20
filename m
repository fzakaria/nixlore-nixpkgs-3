From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Added package for dehydrated.
Date: Thu, 20 Oct 2016 10:52:25 +0000
Message-ID: <19651.c255073702@nixpkgs.nixlore.dev>
In-Reply-To: <19651@nixpkgs.nixlore.dev>
References: <19651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19651#issuecomment-255073702
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This tools tries to create files inside its directory (see BASEDIR). This fails because nix store is readonly.

**UPDATE**, just noticed this can be altered by providing a default configuration.
