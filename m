From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/40]_gnome3:_3.24_=E2=86=92_3.26?=
Date: Tue, 14 Nov 2017 05:03:46 +0000
Message-ID: <29392.c344147580@nixpkgs.nixlore.dev>
In-Reply-To: <29392@nixpkgs.nixlore.dev>
References: <29392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29392#issuecomment-344147580
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased onto current master (previous HEAD was 4e57f35a8ebae15e8d8ef8aeff79fe7ef82de143), updated some more packages, and packaged pipewire so that mutter could handle remote access on Wayland. ~~Unfortunately, when I try to add it to mutter, the build fails.~~

Edit: I have decide not to include the pipewire commits (28e5f0ab7e00a4bde1622dc38352feae9593bcbd & dbd2f5f191132103047247080e90a3ce3a63de81)  to prevent delaying this PR any further.
