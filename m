From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib: add fileContents function
Date: Mon, 01 Aug 2016 10:25:28 +0000
Message-ID: <17357.c236544723@nixpkgs.nixlore.dev>
In-Reply-To: <17357@nixpkgs.nixlore.dev>
References: <17357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17357#issuecomment-236544723
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The name `fileContents` seems bad to me, since it in no way suggests that it strips a trailing newline. Maybe it should be something like `chompFile` (following Perl's `chomp` function).
