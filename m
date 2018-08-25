From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibtool: impure-symlink-style Darwin package
Date: Sat, 25 Aug 2018 20:50:10 +0000
Message-ID: <45634.c415995728@nixpkgs.nixlore.dev>
In-Reply-To: <45634@nixpkgs.nixlore.dev>
References: <45634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45634#issuecomment-415995728
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:-1: on this. Ibtool doesn't come with macOS by default - you need to install xcode for this to work.

If you really need ibtool for a project, you can use ```${darwin.xcode}/Contents/Developer/usr/bin/ibtool```.
