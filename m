From: "eamsden" <eamsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc: Place target system libraries in a separate output
Date: Wed, 04 Mar 2020 14:29:53 +0000
Message-ID: <81716.c594557055@nixpkgs.nixlore.dev>
In-Reply-To: <81716@nixpkgs.nixlore.dev>
References: <81716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81716#issuecomment-594557055
X-GitHub-Login: eamsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli I'm pretty sure this is the reason build-system paths are still making it into the closure for cross-compiled `nix`, just not sure how to fix it.
