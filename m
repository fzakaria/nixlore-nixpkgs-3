From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix qbittorent qmake build error
Date: Thu, 28 Apr 2016 17:56:23 +0000
Message-ID: <15056.c215510428@nixpkgs.nixlore.dev>
In-Reply-To: <15056@nixpkgs.nixlore.dev>
References: <15056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15056#issuecomment-215510428
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably it is better to add `qt5.qmakeHook` to `nativeBuildInputs` instead of `buildInputs`.
