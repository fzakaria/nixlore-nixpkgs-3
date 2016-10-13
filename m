From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: Enable parallel build during bootstrap phase.
Date: Thu, 13 Oct 2016 13:11:17 +0000
Message-ID: <19406.c253508479@nixpkgs.nixlore.dev>
In-Reply-To: <19406@nixpkgs.nixlore.dev>
References: <19406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19406#issuecomment-253508479
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing in favor of #19514 so bootstrap happens in parallel regardless of whether "stdenv.glibc" exists.
