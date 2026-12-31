From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riemann-dash: remove
Date: Thu, 31 Dec 2026 01:47:43 +0000
Message-ID: <602646.r6568981186@nixpkgs.nixlore.dev>
In-Reply-To: <602646@nixpkgs.nixlore.dev>
References: <602646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602646#pullrequestreview-6568981186
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231014743.ngaswZQ99ReuI_4RG8nkU0xi2Fnt-dayafXp52g4mEY@z>

Changes requested.

It feels risky to jump from a tagged release that depends on Sinatra 1.4 to an untagged main commit that depends on Sinatra 4? I'm not that familiar with Ruby though?

Could we ask upstream to:
* add `rackup` to riemann-dash.gemspec
* tag a release

That would also help avoid the awkward override that AFAIK breaks the bundlerUpdateScript.
