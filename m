From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screengrab: init at 2016-02-24
Date: Sat, 15 Oct 2016 08:22:14 +0000
Message-ID: <19561.c253970473@nixpkgs.nixlore.dev>
In-Reply-To: <19561@nixpkgs.nixlore.dev>
References: <19561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19561#issuecomment-253970473
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They have applied this pull request now: https://github.com/QtDesktop/screengrab/pull/29
Could you use `fetchPatch` to download the patch from: `https://github.com/QtDesktop/screengrab/commit/3dbacb9d6f52825689846c798a6c4c95e3815bf6.patch` instead. This makes future maintenance easier.
