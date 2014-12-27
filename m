From: "alexanderkjeldaas" <alexanderkjeldaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] Preview: deterministic build
Date: Sat, 27 Dec 2014 22:50:28 +0000
Message-ID: <2281.c68192669@nixpkgs.nixlore.dev>
In-Reply-To: <2281@nixpkgs.nixlore.dev>
References: <2281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2281#issuecomment-68192669
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw, what is the status re mainlining these changes?

Alexander

On Sat, Dec 27, 2014 at 5:44 PM, Vladimír Čunát notifications@github.com
wrote:

> If you're paranoid, it's enough to check any build with a non-PGO gcc, as
> the output should certainly be the same up to the hashes, only PGO gcc will
> be faster.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/2281#issuecomment-68183388.
