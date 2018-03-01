From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] German Dictionary for Hunspell
Date: Thu, 01 Mar 2018 09:28:45 +0000
Message-ID: <36155.c369531974@nixpkgs.nixlore.dev>
In-Reply-To: <36155@nixpkgs.nixlore.dev>
References: <36155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36155#issuecomment-369531974
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR would introduce `ispell` as a top-level package although it is only used (not even the latest version) for building the dictionary.  Is that acceptable?  Should `ispell` be only a local derivation in dictionaries.nix?  If so, what is the best way to do that?
