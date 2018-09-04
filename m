From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_4_18: HID: core: fix grouping by application
Date: Tue, 04 Sep 2018 23:48:32 +0000
Message-ID: <46061.c418553416@nixpkgs.nixlore.dev>
In-Reply-To: <46061@nixpkgs.nixlore.dev>
References: <46061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46061#issuecomment-418553416
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus it's controlled by the package's meta, See [Chromium](https://github.com/NixOS/nixpkgs/blob/de825a4eaacdfe092e7023159f351cbe6c9a988d/pkgs/applications/networking/browsers/chromium/browser.nix#L54). We can probably increase it to a few hours in a separate PR.

EDIT: It should probably be done [here](https://github.com/kalbasit/nixpkgs/blob/b2423a375fa8acf70ee92cff3cce449f1be7b8f7/pkgs/os-specific/linux/kernel/manual-config.nix#L236-L250).
