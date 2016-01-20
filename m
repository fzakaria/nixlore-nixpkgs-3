From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Dwarf Fortress updates
Date: Wed, 20 Jan 2016 00:40:36 +0000
Message-ID: <12339.c173035097@nixpkgs.nixlore.dev>
In-Reply-To: <12339@nixpkgs.nixlore.dev>
References: <12339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12339#issuecomment-173035097
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've fixed few issues regarding `data/announcement` needed to be writable and cleaned some parts. Let me know what do you think about `theme` argument instead of `extraPackages` -- I think it is pretty self-documenting this way. We lose some flexibility (`extraPackages` allowed to specify several packages which would be overlapped) but I doubt it would be needed by somebody at all.
