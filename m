From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: add patch to include driver path in cache key
Date: Fri, 10 Aug 2018 03:15:06 +0000
Message-ID: <44575.c411963109@nixpkgs.nixlore.dev>
In-Reply-To: <44575@nixpkgs.nixlore.dev>
References: <44575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44575#issuecomment-411963109
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have some ideas about how to upstream this, but it will probably require more intrusive changes which wouldn't be suitable for a nixpkgs patch.

Wouldn't an autoconf option that eventually sets the `DISK_CACHE_KEY` be mostly enough?
