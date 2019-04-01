From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] deepin updates
Date: Mon, 01 Apr 2019 02:00:29 +0000
Message-ID: <58634.c478410564@nixpkgs.nixlore.dev>
In-Reply-To: <58634@nixpkgs.nixlore.dev>
References: <58634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58634#issuecomment-478410564
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also wanted to ask why [6bcee56](https://github.com/NixOS/nixpkgs/commit/6bcee56cd1299e479871092062b372f6f4864b55) is reverted?

At that time those packages stopped compiling and it looked like (wrongly) that they would not be needed anymore. They are still needed for forthcoming packages like dde-file-manager and startdde, though.
