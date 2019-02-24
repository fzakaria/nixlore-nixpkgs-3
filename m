From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot cross-build perl for Android
Date: Sun, 24 Feb 2019 05:05:21 +0000
Message-ID: <56274.c466734780@nixpkgs.nixlore.dev>
In-Reply-To: <56274@nixpkgs.nixlore.dev>
References: <56274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56274#issuecomment-466734780
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why do you need perl on android? I suspect it's not compatible with Android's libc, bionic.
