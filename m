From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bridge-utils: drop; xen: drop bridge-utils dependency
Date: Tue, 15 Dec 2026 01:04:49 +0000
Message-ID: <602587.c7719474962@nixpkgs.nixlore.dev>
In-Reply-To: <602587@nixpkgs.nixlore.dev>
References: <602587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602587#issuecomment-7719474962
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Xen already falls back on iproute2. The diff over a patch file is never pretty, maybe easier to just look at the final patch file and compare.
