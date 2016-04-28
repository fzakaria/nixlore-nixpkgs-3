From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix qbittorent qmake build error
Date: Thu, 28 Apr 2016 18:19:18 +0000
Message-ID: <15056.c215517216@nixpkgs.nixlore.dev>
In-Reply-To: <15056@nixpkgs.nixlore.dev>
References: <15056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15056#issuecomment-215517216
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was explained to me here: https://github.com/NixOS/nixpkgs/pull/13739#discussion_r55220603

> `buildInputs` are dependencies needed by the actual program during runtime while `nativeBuildInputs` are needed to build the derivation. For example a x86 linux machine needs native gcc to build for arm.
