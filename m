From: "jdreaver" <jdreaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vagrant error when adding images since 1.8.4
Date: Tue, 02 Aug 2016 20:12:53 +0000
Message-ID: <17300.c237028780@nixpkgs.nixlore.dev>
In-Reply-To: <17300@nixpkgs.nixlore.dev>
References: <17300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17300#issuecomment-237028780
X-GitHub-Login: jdreaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cloned `nixpkgs`, set it to `nixos-unstable`, manually reverted vagrant to `1.8.1`, and the errors still persisted. I'm pretty sure the problem is with `libarchive` (where `bsdtar` is located).
