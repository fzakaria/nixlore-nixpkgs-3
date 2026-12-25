From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] docbook-xsl-{nons,ns}: migrate to by-name, convert hashes to SRI, inline suffixes
Date: Fri, 25 Dec 2026 18:56:00 +0000
Message-ID: <606956.r6509779355@nixpkgs.nixlore.dev>
In-Reply-To: <606956@nixpkgs.nixlore.dev>
References: <606956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606956#pullrequestreview-6509779355
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

Verified:
* New SRI hashes
* No change in CA hashes of the outputs (when cherry-picked onto master)
* Passthru scripts build

Reviewed-by: SFrijters <SFrijters@users.noreply.github.com>
