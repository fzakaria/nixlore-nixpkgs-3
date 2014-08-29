From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: Update to 7.8 and include Guile support.
Date: Fri, 29 Aug 2014 12:04:24 +0000
Message-ID: <3683.c53867062@nixpkgs.nixlore.dev>
In-Reply-To: <3683@nixpkgs.nixlore.dev>
References: <3683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3683#issuecomment-53867062
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since Guile support adds significantly to the size of the GDB closure (+131 MiB), it should be disabled by default.
