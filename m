From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add service generation for swaylock
Date: Wed, 27 May 2020 22:35:24 +0000
Message-ID: <89019.c634979515@nixpkgs.nixlore.dev>
In-Reply-To: <89019@nixpkgs.nixlore.dev>
References: <89019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89019#issuecomment-634979515
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added a short note to `swaylock` in 023e11ae3407c184eff3463eccc4460d5682a9d1 but unfortunately that will probably not help that much, especially for `home-manager`.

@SeTSeR I'll close this PR as I don't think there's anything we could/should change in Nixpkgs, but feel free to re-open if you disagree ;) Might be a good idea to open a home-manager PR/issue to document this (maybe a hint in the enable option of the home-manager module that the NixOS module for Sway should also be enabled?).
