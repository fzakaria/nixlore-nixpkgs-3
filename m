From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Multithreaded perl on darwin
Date: Sun, 09 Feb 2020 23:46:32 +0000
Message-ID: <73819.c583908907@nixpkgs.nixlore.dev>
In-Reply-To: <73819@nixpkgs.nixlore.dev>
References: <73819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73819#issuecomment-583908907
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This had become an stdenv rebuild on linux, which not supposed to be an effect here.

@knl I think you should investigate or revert to a previous version.
