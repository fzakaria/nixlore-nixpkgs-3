From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt programs segfault on startup in master
Date: Mon, 29 Jul 2019 12:31:47 +0000
Message-ID: <65448.c515971498@nixpkgs.nixlore.dev>
In-Reply-To: <65448@nixpkgs.nixlore.dev>
References: <65448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65448#issuecomment-515971498
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if the revert is enough - `VirtualBox` still fails for me with the following:

```
Qt WARNING: Could not find the Qt platform plugin "xcb" in ""
Qt FATAL: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

[1]    29115 abort      VirtualBox
```
