From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocket-id: 3.2.0 -> 3.3.0
Date: Wed, 23 Dec 2026 14:30:12 +0000
Message-ID: <606309.r6480357685@nixpkgs.nixlore.dev>
In-Reply-To: <606309@nixpkgs.nixlore.dev>
References: <606309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606309#pullrequestreview-6480357685
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Excluding the openapi binary looks fine, it was added in v3 and I don't see the need for it as an end user.

Looks other than the below, it looks good, tested this on my server.
