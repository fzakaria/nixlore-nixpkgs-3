From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcachefs root support
Date: Mon, 05 Nov 2018 00:45:56 +0000
Message-ID: <49671.c435724938@nixpkgs.nixlore.dev>
In-Reply-To: <49671@nixpkgs.nixlore.dev>
References: <49671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49671#issuecomment-435724938
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this PR! It looks ok from my side, but i'm also not that experienced with the filesystem and stage-1 config.

Have you tested it with different setups like encrypted/unencrypted, multiple-devices + encryption? When it don't break anything i think it's ok to merge.

But more reviews are welcome.
