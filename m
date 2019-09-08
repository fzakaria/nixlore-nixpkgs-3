From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.rpclib: init at 5.9.0
Date: Sun, 08 Sep 2019 17:19:38 +0000
Message-ID: <68305.r285226080@nixpkgs.nixlore.dev>
In-Reply-To: <68305@nixpkgs.nixlore.dev>
References: <68305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68305#pullrequestreview-285226080
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You can set the `minimumOCamlVersion` attribute to disable this library on old versions of OCaml (AFAIK, 4.02 and 4.03 are not supported).
