From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: remove unused libgcrypt dependency
Date: Sun, 06 Dec 2026 23:08:07 +0000
Message-ID: <573710.c7466744326@nixpkgs.nixlore.dev>
In-Reply-To: <573710@nixpkgs.nixlore.dev>
References: <573710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573710#issuecomment-7466744326
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206230807.PUF6fbD2yeQXZfPC_ed44ZVzxXmQ5ttzvZhGQKifOxg@z>

Huh, fun, I somehow missed the fact that `cryptoSupport` defaults to `false`.

Either way, would you mind rebasing, so your HEAD includes 27bbdf453d73770f3739cd1e4951bdf9bc66546f, to then revert 27bbdf453d73770f3739cd1e4951bdf9bc66546f along the lines of "unvendor `libxslt` again, now that our `libxslt` is no longer vulnerable thanks to df8291edb6bb772fd7a20274ca38452c18101760"?

Thanks!
