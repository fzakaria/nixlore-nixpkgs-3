From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ed: fix docs location. Fixes #32150. Supersedes #32315.
Date: Thu, 07 Dec 2017 08:06:03 +0000
Message-ID: <32322.c349892533@nixpkgs.nixlore.dev>
In-Reply-To: <32322@nixpkgs.nixlore.dev>
References: <32322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32322#issuecomment-349892533
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd love to be wrong, but I recall the configure script was not influenced by the environment, falling back on its own definition of `CC` which override the environment for `make`.
