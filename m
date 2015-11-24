From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus: fix dconf dependency
Date: Tue, 24 Nov 2015 11:39:56 +0000
Message-ID: <11108.c159239889@nixpkgs.nixlore.dev>
In-Reply-To: <11108@nixpkgs.nixlore.dev>
References: <11108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11108#issuecomment-159239889
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for merging!

As a side note, my first comment was not very clear but without dconf, ibus is **not** functional.

The reason being that there is no default input engine set in ibus.
To set one and to make the setting persistent, dconf is required.

Short version, without dconf ibus is useless as input engines cannot be set.
