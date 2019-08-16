From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: What's the difference between utillinux-1003.1-2008 and util-linux-2.33.1?
Date: Fri, 16 Aug 2019 17:44:10 +0000
Message-ID: <65812.c522093242@nixpkgs.nixlore.dev>
In-Reply-To: <65812@nixpkgs.nixlore.dev>
References: <65812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65812#issuecomment-522093242
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah this is confusing, but basically "util-linux-2.33.1" is the Linux upstream version, while "utillinux-1003.1-2008" is a compatibility package that is meant to work on non-Linux systems. This is mostly useful on macOS where we can't actually build the real util-linux, so we use a compatiblity version. Probably should update the name to be consistent.
