From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: 1.13.1 -> 17.03.0-ce
Date: Tue, 14 Mar 2017 09:10:47 +0000
Message-ID: <23872.r26752612@nixpkgs.nixlore.dev>
In-Reply-To: <23872@nixpkgs.nixlore.dev>
References: <23872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23872#pullrequestreview-26752612
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@NeQuissimus you need to update overrides packages commit/rev below this (`runc`, `containerd`, …), they might have change (some have I'm sure).

```
RUNC_COMMIT=a01dafd48bc1c7cc12bdb01206f9fea7dd6feb70
CONTAINERD_COMMIT=977c511eda0925a723debdc94d09459af49d082a
TINI_COMMIT=949e6facb77383876aeff8a6944dde66b3089574
LIBNETWORK_COMMIT=0f534354b813003a754606689722fe253101bc4e
```
(https://github.com/docker/docker/blob/v17.03.0-ce/hack/dockerfile/binaries-commits)
