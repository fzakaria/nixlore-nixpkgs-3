From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Thunderbird: Fix default mail client detection
Date: Mon, 17 Apr 2017 19:46:56 +0000
Message-ID: <24961.c294570866@nixpkgs.nixlore.dev>
In-Reply-To: <24961@nixpkgs.nixlore.dev>
References: <24961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24961#issuecomment-294570866
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Voilà, I got it working properly. This is difficult because we need to use wrapGAppsHook when gtk3 is enabled, and makeWrapper otherwise...

@abbradar Would you mind reviewing this ?
