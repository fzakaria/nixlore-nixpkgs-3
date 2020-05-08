From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_networkmanager:_1.22.10_=E2=86=92_1.26.0?=
Date: Fri, 08 May 2020 20:28:13 +0000
Message-ID: <87286.c626006092@nixpkgs.nixlore.dev>
In-Reply-To: <87286@nixpkgs.nixlore.dev>
References: <87286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87286#issuecomment-626006092
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:woman_shrugging: 

> * Drop dependencies for libpolkit-agent-1 and libpolkit-gobject-1.

It still has a runtime dependency on `polkit-agent-helper-1` and build-time dependencies on the pkg-config files.

Also do not like how easily it can fall through `/usr`:

https://gitlab.freedesktop.org/NetworkManager/NetworkManager/-/merge_requests/365/diffs?commit_id=df1d214b2ea7dc65cc8c20658c66a97eb222569a#0cc1139e3347f573ae1feee5b73dbc8a8a21fcfa_500_501
