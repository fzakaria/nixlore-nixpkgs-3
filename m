From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove `pythonPackages.flask_cache`
Date: Thu, 19 Jul 2018 11:58:45 +0000
Message-ID: <43693.c406251208@nixpkgs.nixlore.dev>
In-Reply-To: <43693@nixpkgs.nixlore.dev>
References: <43693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43693#issuecomment-406251208
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

long story short, I wanted to try out `flask_cache`, found `flask_caching` (and it's outdated and broken), so I decided to drop it from my package set and contribute it back to upstream nixpkgs.
`graphite_api` was just a "fallout" as it depended on `flask_cache`, that's all :)
