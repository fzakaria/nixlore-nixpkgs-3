From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: update to 2.20 (does not build yet)
Date: Mon, 27 Oct 2014 11:09:38 +0000
Message-ID: <4005.c60577441@nixpkgs.nixlore.dev>
In-Reply-To: <4005@nixpkgs.nixlore.dev>
References: <4005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4005#issuecomment-60577441
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's caused by the gcc or binutils in bootstrapTools being too old. It builds fine against the current stdenv. So I'll try to update bootstrapTools.
