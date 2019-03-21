From: "siers" <siers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruby: export generic builder
Date: Thu, 21 Mar 2019 02:23:52 +0000
Message-ID: <55636.c475094210@nixpkgs.nixlore.dev>
In-Reply-To: <55636@nixpkgs.nixlore.dev>
References: <55636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55636#issuecomment-475094210
X-GitHub-Login: siers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could just move the `versionStr -> rubyVersion` function from `mkRuby` into a function with its own name so you could 'get' it without having to read the implementation. How 'bout that? :P

Do those rebuilds qualify this as non-mergable for now?
