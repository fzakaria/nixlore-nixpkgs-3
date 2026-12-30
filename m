From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] sequoia-*: use OpenSSL backend for PQC support; sequoia-{wot,git}: update
Date: Wed, 30 Dec 2026 07:32:14 +0000
Message-ID: <598119.c8213705833@nixpkgs.nixlore.dev>
In-Reply-To: <598119@nixpkgs.nixlore.dev>
References: <598119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598119#issuecomment-8213705833
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230073214.QpWMLjoGwoZHPed_IHX2gUJ0yntL3Fb_ITQHfzLpg-w@z>

> hey there, any update on that? @ap-1 I looked a bit into the remaining nettle_3 removal blockers and there are several sequoia packages: sequoia-chameleon-gnupg sequoia-git sequoia-sop sequoia-sqv sequoia-wot sequoia-sq

After this PR, none of these will build with `nettle_3` anymore, but `sequoia-wot` still needs it for its tests. And `sequoia-sq` when its tests are turned back on
