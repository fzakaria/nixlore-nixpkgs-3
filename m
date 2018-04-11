From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Unix-tools: Cleanup and more tweaks
Date: Wed, 11 Apr 2018 00:10:28 +0000
Message-ID: <38712.c380285877@nixpkgs.nixlore.dev>
In-Reply-To: <38712@nixpkgs.nixlore.dev>
References: <38712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38712#issuecomment-380285877
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eventually I want to rename "musl-getconf" and "musl-getent" to something like "bsd-getconf" and "bsd-getent" and change to upstream (NetBSD provides these files but they work on Linux as well).
