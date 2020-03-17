From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mopidy: Create a mopidyPackages set
Date: Tue, 17 Mar 2020 09:41:20 +0000
Message-ID: <82651.c599973860@nixpkgs.nixlore.dev>
In-Reply-To: <82651@nixpkgs.nixlore.dev>
References: <82651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82651#issuecomment-599973860
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jluttine The `mopdy-local-*` plugins have been deprecated upstream and rolled into a new plugin called `https://github.com/mopidy/mopidy-local`.

It would be much better if someone who is actually using these plugins update them than if I do it since I don't know what to test.
