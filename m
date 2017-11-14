From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add basic ZFS tests
Date: Tue, 14 Nov 2017 04:02:51 +0000
Message-ID: <31618.r76325608@nixpkgs.nixlore.dev>
In-Reply-To: <31618@nixpkgs.nixlore.dev>
References: <31618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31618#pullrequestreview-76325608
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Perhaps factor out the common stuff for both? The duplication sounds like it'll be quite annoying to maintain if we make the tests more sophisticated. It seems like they could live in the same file. See how something like the installer test works, for example
