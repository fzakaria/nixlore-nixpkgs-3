From: "ekpdt" <ekpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cortextool: init at version 0.1.4
Date: Tue, 12 May 2020 20:26:02 +0000
Message-ID: <87627.c627574471@nixpkgs.nixlore.dev>
In-Reply-To: <87627@nixpkgs.nixlore.dev>
References: <87627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87627#issuecomment-627574471
X-GitHub-Login: ekpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible this is a generalized problem with the go packaging rather than a platform specific issue? Both `aarch64-linux` and `x86_64-linux` fail with a complaint about the `+incompatible` suffix [introduced in go 1.13](https://golang.org/doc/go1.13#modules)
`k8s.io/client-go@v12.0.0+incompatible: invalid version: +incompatible suffix not allowed: module contains a go.mod file, so semantic import versioning is required`
