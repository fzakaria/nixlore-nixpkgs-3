From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: add patch to include driver path in cache key
Date: Fri, 10 Aug 2018 03:48:42 +0000
Message-ID: <44575.c411967231@nixpkgs.nixlore.dev>
In-Reply-To: <44575@nixpkgs.nixlore.dev>
References: <44575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44575#issuecomment-411967231
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg Yeah, that's probably the way to go.  I was thinking it would be nice to change the function->timestamp helper to return a blob containing the absolute path and timestamp, but that's probably more trouble than it's worth.
