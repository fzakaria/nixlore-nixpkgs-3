From: "kampfschlaefer" <kampfschlaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_containers:_fix_broken_/etc/hosts_entries_when_?= =?utf-8?q?localAddress_contains_=E2=80=A6?=
Date: Mon, 12 Dec 2016 19:57:25 +0000
Message-ID: <20956.c266535313@nixpkgs.nixlore.dev>
In-Reply-To: <20956@nixpkgs.nixlore.dev>
References: <20956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20956#issuecomment-266535313
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst Good point, so you would want another attribute `localAddressNetmask` to be used when `hostBridge` is used?
