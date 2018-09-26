From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] Preview: deterministic build
Date: Wed, 26 Sep 2018 17:52:31 +0000
Message-ID: <2281.c424810028@nixpkgs.nixlore.dev>
In-Reply-To: <2281@nixpkgs.nixlore.dev>
References: <2281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2281#issuecomment-424810028
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(triage) My reading of the comments in this thread is that most of the changes either have been merged or are no longer needed. The remaining changes that would require being split out to separate PRs would be:
 * [GCC stuff](https://github.com/NixOS/nixpkgs/pull/2281/files#diff-6a1aa6c7a7b76c90dd9b53dfe53ace94) (should be done, see https://github.com/NixOS/nixpkgs/pull/51510)
 * [Faking the time in stdenv](https://github.com/NixOS/nixpkgs/pull/2281/files#diff-7a1764865f30c6cb4c22c2654ebe9a38)
 * [Numbering the names of stdenv](https://github.com/NixOS/nixpkgs/pull/2281/files#diff-d7222640d82ff920625e9311d05a0137)
 * [Fake date command in stdenv](https://github.com/NixOS/nixpkgs/pull/2281/files#diff-96219afccbe3b5e41550ab810c16b025)

Does that sound correct to those actually involved?
