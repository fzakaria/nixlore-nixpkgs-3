From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: folly (x86_64-darwin)
Date: Wed, 30 Dec 2026 21:19:20 +0000
Message-ID: <490461.c8234990936@nixpkgs.nixlore.dev>
In-Reply-To: <490461@nixpkgs.nixlore.dev>
References: <490461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490461#issuecomment-8234990936
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to build fine now
```
$ hydra-check -a aarch64-darwin folly
Build Status for folly.aarch64-darwin on jobset nixpkgs/unstable
https://hydra.nixos.org/job/nixpkgs/unstable/folly.aarch64-darwin
✔  folly-2026.07.27.00  2026-12-30  https://hydra.nixos.org/build/358943653
✔  folly-2026.07.27.00  2026-12-24  https://hydra.nixos.org/build/358203975
✔  folly-2026.07.27.00  2026-12-16  https://hydra.nixos.org/build/356983061
✔  folly-2026.07.27.00  2026-11-29  https://hydra.nixos.org/build/355814745
✔  folly-2026.07.27.00  2026-11-28  https://hydra.nixos.org/build/354488959
✔  folly-2026.07.27.00  2026-11-22  https://hydra.nixos.org/build/354420949
✔  folly-2026.07.27.00  2026-11-11  https://hydra.nixos.org/build/352367992
✔  folly-2026.07.27.00  2026-11-07  https://hydra.nixos.org/build/352325910
✔  folly-2026.07.27.00  2026-11-01  https://hydra.nixos.org/build/349434029
✔  folly-2026.07.27.00  2026-10-08  https://hydra.nixos.org/build/348449103
```
