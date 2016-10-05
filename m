From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add polkit.packages
Date: Wed, 05 Oct 2016 17:35:05 +0000
Message-ID: <19256.c251743994@nixpkgs.nixlore.dev>
In-Reply-To: <19256@nixpkgs.nixlore.dev>
References: <19256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19256#issuecomment-251743994
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is good time for incompatible changes, and I think this is a good one. I'm not sure about how much users intentionally add something to `environment.systemPackages` to get it in polkit. It seems to me that it's mostly done by us (modules from DMs etc.) so the amount of breakage won't be so bad.

This should be mentioned in release notes if implemented.
