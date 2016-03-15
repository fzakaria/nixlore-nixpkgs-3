From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ensure that we can evaluate the platform attribute of ocaml packages.
Date: Tue, 15 Mar 2016 08:39:17 +0000
Message-ID: <13897.c196720575@nixpkgs.nixlore.dev>
In-Reply-To: <13897@nixpkgs.nixlore.dev>
References: <13897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13897#issuecomment-196720575
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that the solution implemented in commit d000bcd would forward
> the platform attribute to every ocaml modules, thus making them build
> on hydra, if we do not forward the `hydraPlatform` too.

Do you have any evidence to justify this claim? I think you are wrong.

Also, setting an empty list of platforms is false information. I think
this commit should be reverted.
