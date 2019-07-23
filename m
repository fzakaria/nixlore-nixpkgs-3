From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: Make systemd support configurable
Date: Tue, 23 Jul 2019 03:12:40 +0000
Message-ID: <61581.c514036504@nixpkgs.nixlore.dev>
In-Reply-To: <61581@nixpkgs.nixlore.dev>
References: <61581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61581#issuecomment-514036504
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed on master (290cfc767c810226dde1db7e070a34e5fb8a11a1). `versionAtLeast` was called with arguments in the wrong order.

Note that even the NixOS tests for postgresql fail with the original change that was merged. Please run NixOS tests as part of PR reviews.
