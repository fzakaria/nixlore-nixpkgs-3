From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palp: correct metadata for repology
Date: Tue, 07 Apr 2020 22:32:01 +0000
Message-ID: <84666.c610652693@nixpkgs.nixlore.dev>
In-Reply-To: <84666@nixpkgs.nixlore.dev>
References: <84666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84666#issuecomment-610652693
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Mh, I do think that having the number of dimensions in the derivation name is valuable. Can we maybe set `pname` to `palp` but still define a custom `name` with the dimensions included?

I don't think so, because mkDerivation first checks for name, and uses it if available. However, I'm not super familiar with what affects the `packages.json` that gets consumed by repology. @ryantm
