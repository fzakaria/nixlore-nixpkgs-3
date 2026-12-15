From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcamera: enable structuredAttrs
Date: Tue, 15 Dec 2026 12:00:36 +0000
Message-ID: <602572.c7734166566@nixpkgs.nixlore.dev>
In-Reply-To: <602572@nixpkgs.nixlore.dev>
References: <602572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602572#issuecomment-7734166566
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it likes such a large PR (in terms of affected packages); runs failed because of disk space.
That's why I normally like to verify CA hashes only if possible for this type of PR, but here the `.sign` files are apparently affected by any change.
