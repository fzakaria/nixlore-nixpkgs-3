From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/40]_gnome3:_3.24_=E2=86=92_3.26?=
Date: Wed, 29 Nov 2017 10:35:39 +0000
Message-ID: <29392.c347819812@nixpkgs.nixlore.dev>
In-Reply-To: <29392@nixpkgs.nixlore.dev>
References: <29392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29392#issuecomment-347819812
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The switch of the default vala in 5a3b7ef2e7fa8ec748e1746403cb317b2d91b46d broke some things: gencfsm (d6431833beaec13fd8706762208fe2a790a0745b), libskk (6c823833707c798c3300b861eaee55288407814e). (This may not be exhaustive.)
