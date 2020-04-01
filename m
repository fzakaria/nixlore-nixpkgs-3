From: "cgevans" <cgevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gwyddion: support darwin
Date: Wed, 01 Apr 2020 07:44:19 +0000
Message-ID: <83914.c607089051@nixpkgs.nixlore.dev>
In-Reply-To: <83914@nixpkgs.nixlore.dev>
References: <83914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83914#issuecomment-607089051
X-GitHub-Login: cgevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the libunique derivation does not have darwin set as supported, though it will build if allowUnsupportedSystem is set, and that's causing the ofborg build to fail.
