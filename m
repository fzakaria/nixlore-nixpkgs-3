From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] travis-ci improvements
Date: Mon, 25 Jul 2016 18:46:30 +0000
Message-ID: <13006.c235046585@nixpkgs.nixlore.dev>
In-Reply-To: <13006@nixpkgs.nixlore.dev>
References: <13006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13006#issuecomment-235046585
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens Yes, we'd want the store paths at least. I'll close this as @matthewbauer did awesome job on travis end. We just need to figure out how to silence build command correctly while still keeping last x lines.
