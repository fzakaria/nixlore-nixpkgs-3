From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Fri, 04 Mar 2016 08:13:51 +0000
Message-ID: <7701.c192176072@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-192176072
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

True for `nix-env`. For `systemPackages` I don't remember the current branch state, but it's not ideal. 

Well, the related stuff probably isn't a real merge blocker anyway, but it would be nice to settle soon on some reasonable way to handle what is installed. In master we already have lots of hacky `// { outputs = ... }` overrides.
