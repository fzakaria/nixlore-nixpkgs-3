From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation: depsHostBuild -> depsHostHost
Date: Mon, 23 Jul 2018 19:32:32 +0000
Message-ID: <44025.c407174561@nixpkgs.nixlore.dev>
In-Reply-To: <44025@nixpkgs.nixlore.dev>
References: <44025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44025#issuecomment-407174561
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I sort of feel trivial refactors like this should go straight to staging-next...

But this is going to cause everything to be rebuilt in staging-next? Then no, it defeats the entire purpose of staaging-next.
