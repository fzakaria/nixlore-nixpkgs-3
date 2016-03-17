From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hipchat: 2.2.1388 -> 4.0.1631
Date: Thu, 17 Mar 2016 12:39:30 +0000
Message-ID: <13989.c197859966@nixpkgs.nixlore.dev>
In-Reply-To: <13989@nixpkgs.nixlore.dev>
References: <13989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13989#issuecomment-197859966
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built this locally. Running `result/bin/hipchat` fails, however: `[...] libexec/hipchat/lib/HipChat.bin: error while loading shared libraries: libGL.so.1: cannot open shared object file: No such file or directory`. Not on NixOS.

Probably not a regression, though.
