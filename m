From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add video recording to NixOS VM tests
Date: Sun, 06 Sep 2020 12:37:49 +0000
Message-ID: <41165.r483139634@nixpkgs.nixlore.dev>
In-Reply-To: <41165@nixpkgs.nixlore.dev>
References: <41165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41165#pullrequestreview-483139634
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

As much as I appreciate the feature by itself, why can't we just run qemu with vnc enabled, and use something to record from there?

After a quick look, [vnc2flv](https://virtuallyfun.com/wordpress/2011/04/27/recording-qemus-vnc-output-to-a-flash-file/) or [`vnc-recorder`](https://github.com/saily/vnc-recorder) should do the trick, without needing to build a custom qemu.
