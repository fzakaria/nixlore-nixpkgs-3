From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `cxxbridge` related build failure: `taskwarrior3` & `katvan`
Date: Mon, 28 Dec 2026 20:25:42 +0000
Message-ID: <608140.c8163264773@nixpkgs.nixlore.dev>
In-Reply-To: <608140@nixpkgs.nixlore.dev>
References: <608140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608140#issuecomment-8163264773
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228202542.AkiuBVQTYKrFUPY4Fcj3UwFhb3o3opxp8A7bCs0iIVE@z>

Upstream seems to build without errors on aarch64-darwin:

```console
$ rustc --version
rustc 1.101.0 (4fe83d837 2026-12-22)
$ build/src/task --version
3.6.0
```
