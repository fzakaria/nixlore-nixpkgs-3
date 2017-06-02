From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] displayManager, windowManager, desktopManager: use extensible option types
Date: Fri, 02 Jun 2017 13:09:05 +0000
Message-ID: <20271.c305782491@nixpkgs.nixlore.dev>
In-Reply-To: <20271@nixpkgs.nixlore.dev>
References: <20271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20271#issuecomment-305782491
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added commits for desktop managers and window managers.

@nbp The PR is ready to review, could you please review it again when you have some time?

---

Passing the following tests, unchecked means failure:
- [x] test.gnome3
- [ ] tests.gnome3-gdm
- [x] tests.i3wm
- [x] tests.plasma5
- [x] sddm.default
- [x] sddm.autoLogin
- [x] slim
- [x] xfce

`gnome3-gdm` was also failing on the latest `nixos-unstable` (http://hydra.nixos.org/build/53595717), so I suppose the failure reason is not related to this PR contents.
