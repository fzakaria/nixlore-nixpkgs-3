From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Webkitgtk: cookie policy and samesite bypass via file: documents and blob: popups
Date: Sat, 19 Dec 2026 14:38:06 +0000
Message-ID: <603749.c7868937101@nixpkgs.nixlore.dev>
In-Reply-To: <603749@nixpkgs.nixlore.dev>
References: <603749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603749#issuecomment-7868937101
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initially there was no indication which version _fixes_ this issue (upstream bug is private, no info in the CVE or RedHat issue).

But now https://webkitgtk.org/security/WSA-2026-0008.html clarifies it: 2.54.4 fixes the issue, for which I already have an open PR (https://github.com/NixOS/nixpkgs/pull/596781).
