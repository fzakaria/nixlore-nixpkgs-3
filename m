From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefoxPackages.*: remove unsupported packages, clean up derivation
Date: Sun, 09 Feb 2020 14:16:56 +0000
Message-ID: <79115.c583850307@nixpkgs.nixlore.dev>
In-Reply-To: <79115@nixpkgs.nixlore.dev>
References: <79115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79115#issuecomment-583850307
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Icecat isnt properly maintained (based on an unsupported ESR), SLNOS "tor-browser" suggested maintaining a fork, and Firefox 52 is [entirely insecure](https://blog.mozilla.org/addons/2017/10/03/legacy-add-on-support-on-firefox-esr/) thus doesn't belong into nixpkgs master (IMHO) - I don't currently see a firefox flavor that could be immediately added.

Should we drop ghostscript then? I mean, it is also insecure for random downloaded stuff, and also has some uses in local-only settings.
