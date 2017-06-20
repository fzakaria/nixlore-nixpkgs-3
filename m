From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minikube: Cannot build glusterfs
Date: Tue, 20 Jun 2017 19:52:17 +0000
Message-ID: <26721.c309870879@nixpkgs.nixlore.dev>
In-Reply-To: <26721@nixpkgs.nixlore.dev>
References: <26721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26721#issuecomment-309870879
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Likely related to https://github.com/NixOS/nixpkgs/issues/26600 Applying patch from https://github.com/NixOS/nixpkgs/commit/ecc34cbdb3f04855f7140b96d3631f0f2a4bd9ae on top of 17.03  @ 76d649b594 fixes the build for me.
