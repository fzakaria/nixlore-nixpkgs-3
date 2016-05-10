From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] wine-unstable: 1.9.7 -> 1.9.11; add optional dependencies; opencl-icd: init; refactor flags
Date: Tue, 10 May 2016 23:16:17 +0000
Message-ID: <15367.c218319400@nixpkgs.nixlore.dev>
In-Reply-To: <15367@nixpkgs.nixlore.dev>
References: <15367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15367#issuecomment-218319400
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, May 10, 2016 at 02:52:53PM -0700, Nikolay Amiantov wrote:

> Having said that, some people might actually find this useful.
> I propose to go with one addition at a time, backed by a use
> case. When the mass reaches critical levels we can refactor
> things to add `with*` flags so that people would get what they
> want with recompilation. What do you think?

I am agreed with it. May be with couple presets, like "wineFull".
Also wineStaging can get some customization.

(anyway most games usually stick with "wine version, that work
 stable with that game", so rebuilds is unavoidable ;))
