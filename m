From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] redshift/geoclue/localtime: progress in fixing agent confusion
Date: Thu, 09 Aug 2018 21:54:29 +0000
Message-ID: <44820.c411910034@nixpkgs.nixlore.dev>
In-Reply-To: <44820@nixpkgs.nixlore.dev>
References: <44820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44820#issuecomment-411910034
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I diffed the release tarball and the source checkout - it looks like the tarball has had some generation steps done, and is generally a bit different. I think perhaps we're not meant to build the docs from the release tarball - I think we should probably just switch to building this from git, but that can be in a different PR.
