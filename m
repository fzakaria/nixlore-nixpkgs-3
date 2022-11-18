From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request `zulip` (server, not `zulip-desktop`)
Date: Fri, 18 Nov 2022 20:43:35 +0000
Message-ID: <50209.c1320504027@nixpkgs.nixlore.dev>
In-Reply-To: <50209@nixpkgs.nixlore.dev>
References: <50209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50209#issuecomment-1320504027
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The package/lockfile reference is some sort of codeload.github.com path, is it normal?

Hmmm, @andersk can explain better. This is the [relevant commit](https://github.com/zulip/zulip/commit/27eed09a840c408d112205826d2639615d3e679a), and [this commit](https://github.com/zulip/zulip/commit/b5dc35ce47c06e56e53733fbb83a23cd6ab3f4fa) has the rationale.
