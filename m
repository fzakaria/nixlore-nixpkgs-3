From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: 1.23.2 -> 1.24.2
Date: Sun, 25 Sep 2016 11:36:55 +0000
Message-ID: <18943.c249416776@nixpkgs.nixlore.dev>
In-Reply-To: <18943@nixpkgs.nixlore.dev>
References: <18943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18943#issuecomment-249416776
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The stdenv bootstrap, comes with its own variant of busybox.
Which makes the patch unnecessary in my opinion.
Is this correct? @edolstra
