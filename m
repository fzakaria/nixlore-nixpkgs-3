From: "zibaone" <zibaone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kodiPackages.sendtokodi: 0.9.924 -> 0.11.3
Date: Sun, 20 Dec 2026 12:22:15 +0000
Message-ID: <570970.c7886606141@nixpkgs.nixlore.dev>
In-Reply-To: <570970@nixpkgs.nixlore.dev>
References: <570970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570970#issuecomment-7886606141
X-GitHub-Login: zibaone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220122215.YYEHQkHFilOwOra_LHaSc7nI52pDTHe4JijYlTeSWF0@z>

Bumped to v0.11.3 in acffd9931148 (`0.10.3 -> 0.11.3`, hash updated): no new runtime dependencies and the system yt-dlp/Deno wiring and setting IDs are unchanged. Upstream test suite on 0.11.3: 469 passed, 1 skipped; `kodiPackages.sendtokodi` builds on x86_64-linux and the build-time setting/link assertions pass. All review comments from the earlier revision are still addressed. @pks-t as listed maintainer (and @Mynacol / @Zocker1999NET who reviewed the earlier revision), could you take another look when you have a moment?
