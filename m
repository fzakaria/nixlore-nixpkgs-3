From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zotero. Flaky build inputs due to hammering archive.org
Date: Thu, 31 Dec 2026 16:18:07 +0000
Message-ID: <609634.c8259357080@nixpkgs.nixlore.dev>
In-Reply-To: <609634@nixpkgs.nixlore.dev>
References: <609634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/609634#issuecomment-8259357080
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why does it vendor the CR lists in the first place? The whole point of those is that they change at runtime. That's broken behaviour in any case.

You should really ask upstream about this.
