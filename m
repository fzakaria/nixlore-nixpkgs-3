From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildOcaml: remove camlp4 dependency
Date: Wed, 31 Jul 2019 14:01:45 +0000
Message-ID: <65632.c516862170@nixpkgs.nixlore.dev>
In-Reply-To: <65632@nixpkgs.nixlore.dev>
References: <65632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65632#issuecomment-516862170
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO it’s a waste. `buildOcaml` is legacy that we should not maintain.

Are there really packages that use `buildOcaml` and are meant to be compatible with recent versions of OCaml? It should be more valuable to just fix them.
