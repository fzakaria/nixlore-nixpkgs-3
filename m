From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencollada: include pcre.h (KhronosGroup/OpenCOLLADA#570)
Date: Tue, 31 Jul 2018 18:24:28 +0000
Message-ID: <44126.c409320513@nixpkgs.nixlore.dev>
In-Reply-To: <44126@nixpkgs.nixlore.dev>
References: <44126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44126#issuecomment-409320513
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does the new commit work? I guess I successfully isolated the hunk, though if I try to change the file endings in the hunk, it fails to get patched on mine, which results in the patch having unix line endings for the file but dos line endings in the hunk. (Original Issue: https://github.com/KhronosGroup/OpenCOLLADA/issues/570)
