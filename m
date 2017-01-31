From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support: add `strings-replace` tool
Date: Tue, 31 Jan 2017 19:07:17 +0000
Message-ID: <22323.c276459670@nixpkgs.nixlore.dev>
In-Reply-To: <22323@nixpkgs.nixlore.dev>
References: <22323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22323#issuecomment-276459670
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that there already is a `replace-literal` command (in the `replace` package). IIRC it handles binaries correctly, but I'm not sure. Once upon a time it was part of stdenv (used in the implementation of `substitute`).
