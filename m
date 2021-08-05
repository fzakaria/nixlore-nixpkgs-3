From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/initrd: Add thin-provisioning-tools binaries
Date: Thu, 05 Aug 2021 13:38:01 +0000
Message-ID: <46541.c893467235@nixpkgs.nixlore.dev>
In-Reply-To: <46541@nixpkgs.nixlore.dev>
References: <46541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46541#issuecomment-893467235
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could do that, although the option kind of has a misleading name, then.

Then again, `cache_check` is just a symlink to `pdata_tools`, like `thin_check`, so this won't increase the initrd size. And the `cache_*` tools _are_ part of `thin-provisioning-tools`.

I'll open a PR.
