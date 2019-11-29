From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_coq=5F8=5F10:_8.10.1_=E2=86=92_8.10.2?=
Date: Fri, 29 Nov 2019 09:13:13 +0000
Message-ID: <74543.c559717198@nixpkgs.nixlore.dev>
In-Reply-To: <74543@nixpkgs.nixlore.dev>
References: <74543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74543#issuecomment-559717198
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure on darwin of “shared-mime-info” is recent but not related to this PR. It is due to an incorrect shebang in the “itstool” program.
