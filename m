From: "mourogurt" <mourogurt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtoxcore: 0.2.24 -> 0.2.25
Date: Mon, 21 Dec 2026 14:05:30 +0000
Message-ID: <588768.c7914627657@nixpkgs.nixlore.dev>
In-Reply-To: <588768@nixpkgs.nixlore.dev>
References: <588768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588768#issuecomment-7914627657
X-GitHub-Login: mourogurt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The toxvpn failure on aarch64-darwin is pre-existing and unrelated to this update. It is caused by upstream issues [#55](https://github.com/cleverca22/toxvpn/issues/55) and [#54](https://github.com/cleverca22/toxvpn/issues/54). If no upstream fix is expected in the foreseeable future, Darwin should be dropped from toxvpn’s supported platforms in a separate PR.
