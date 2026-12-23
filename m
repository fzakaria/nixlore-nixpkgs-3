From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: libgcrypt removal
Date: Wed, 23 Dec 2026 17:22:59 +0000
Message-ID: <573961.c8001995476@nixpkgs.nixlore.dev>
In-Reply-To: <573961@nixpkgs.nixlore.dev>
References: <573961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573961#issuecomment-8001995476
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW note that `knownVulnerabilities` seem to be overridable in downstream consumers, if we ever get to the point of adding that to `libgcrypt` globally but exempting the use that has been reviewed to not be the worst-case scenario.
