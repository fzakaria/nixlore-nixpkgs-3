From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fflas-ffpack: Add darwin support
Date: Wed, 15 Aug 2018 23:42:09 +0000
Message-ID: <45013.c413374096@nixpkgs.nixlore.dev>
In-Reply-To: <45013@nixpkgs.nixlore.dev>
References: <45013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45013#issuecomment-413374096
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So if you want to double check what the reason for the failures is, you could write an `spkg-check` for sage's fflas-ffpack and try to build sage with tests from there. But that will take a long time and is quite some effort that will likely have the same failure as here. I'd try the upstream report first. Often times an issue packagers spend ages to debug is obvious to people familiar with the internals.
