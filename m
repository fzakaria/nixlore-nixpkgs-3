From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] chromium: Add optional vaapi hw video decoding support
Date: Mon, 04 Mar 2019 19:36:36 +0000
Message-ID: <56794.c469391179@nixpkgs.nixlore.dev>
In-Reply-To: <56794@nixpkgs.nixlore.dev>
References: <56794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56794#issuecomment-469391179
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not just the GN flag, also the blacklist and the flags need to be changed in 73 - just as described in the commit you linked.
