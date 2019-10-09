From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_12: disable flakey TestGcSys test
Date: Wed, 09 Oct 2019 07:44:11 +0000
Message-ID: <70368.c539880799@nixpkgs.nixlore.dev>
In-Reply-To: <70368@nixpkgs.nixlore.dev>
References: <70368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70368#issuecomment-539880799
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed that @vcunat applied the upstream patch in https://github.com/NixOS/nixpkgs/commit/d8218de5c53c5b1984d27f37182ced01a88808b0 to master, which was previously tried in https://github.com/NixOS/nixpkgs/pull/69359

Let's see what it does this time, but I think this PR might still remain necessary.
