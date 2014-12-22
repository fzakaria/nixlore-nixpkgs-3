From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Unison: Use HTTPS, not HTTP
Date: Mon, 22 Dec 2014 07:22:45 +0000
Message-ID: <5417.c67808835@nixpkgs.nixlore.dev>
In-Reply-To: <5417@nixpkgs.nixlore.dev>
References: <5417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5417#issuecomment-67808835
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The security of determining the hash when committing it to nixpkgs is left to the author. After that, with a fixed hash it doesn't matter at all where the file comes from, as long as the hash is the same (we do assume that collisions are infeasible to find).
