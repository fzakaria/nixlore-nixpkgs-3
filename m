From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptsetup: make systemd token modules discoverable
Date: Fri, 06 Feb 2026 05:48:42 +0000
Message-ID: <487497.r3760943989@nixpkgs.nixlore.dev>
In-Reply-To: <487497@nixpkgs.nixlore.dev>
References: <487497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487497#pullrequestreview-3760943989
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260206054842.wkJKDJ68VnuRAqaBU-B0rRjN7mrx_aLVx5nFT-nKV6k@z>

`cryptsetup.tests` all pass with a cherry-pick against master:

/nix/store/nbmgnwbddhswg6830553vpk8inlv7xdy-vm-test-run-installer-luksroot-format1
/nix/store/nx4b5vjx6x29snax0kmhjjcgcxa3h01k-vm-test-run-installer-luksroot-format1
/nix/store/jll4rvpcqx72k7070vfj2z9gqc18dslp-vm-test-run-installer-luksroot-format2


Can you squash your commits and use `cryptsetup: make systemd token modules discoverable` as the first line of the commit? Other than that looks good to merge to me 👍
