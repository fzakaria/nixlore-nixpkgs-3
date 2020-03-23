From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoPackage: enable strictDeps
Date: Mon, 23 Mar 2020 20:10:10 +0000
Message-ID: <82786.c602829121@nixpkgs.nixlore.dev>
In-Reply-To: <82786@nixpkgs.nixlore.dev>
References: <82786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82786#issuecomment-602829121
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I may not have yet understand very well the purpose of `strictDeps` and how it works. Is it well documented somewhere? Maybe in a blog article, or in a topic in the forum?

Why in the case of `dde-api`, `dde-daemon`, and `startdde`, some build dependencies needs to migrate from `nativeBuildInputs` to `buildInputs` when `strictDeps` is true?
