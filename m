From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.go-x11-client: init at 0.0.4.1
Date: Wed, 19 Sep 2018 14:32:40 +0000
Message-ID: <46885.c422827057@nixpkgs.nixlore.dev>
In-Reply-To: <46885@nixpkgs.nixlore.dev>
References: <46885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46885#issuecomment-422827057
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>This just creates a package containing the go source code for go-x11-client.
Doesn't make much sense to me. Why should we package go code that is available directly on github?

Because it is released and it is a build dependency for other packages (dde-api, for instance; see https://github.com/NixOS/nixpkgs/pull/46833) which does not build easily using `buildGoPackage`.
