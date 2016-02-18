From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium/plugins: use jq for extracting the Flash version
Date: Thu, 18 Feb 2016 18:46:49 +0000
Message-ID: <13094.c185855074@nixpkgs.nixlore.dev>
In-Reply-To: <13094@nixpkgs.nixlore.dev>
References: <13094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13094#issuecomment-185855074
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welp, can't seem to reproduce it either right now — I'll have to dig through my store and find the offending version.
I wrote this fix after @eddyb encountered it, and I could reproduce it previously.
Dug out from IRC logs from this morning:

```
> navigator.plugins[1].description
"Shockwave Flash /nix/store/3nhny91c155qx7y8v1rzhvw0v3br8y7x-chromium-binary-plugins-flashVersion.2 r999"
```
