From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix some USB keyboards not working in initrd shell
Date: Tue, 08 Apr 2014 14:09:20 +0000
Message-ID: <2169.c39851901@nixpkgs.nixlore.dev>
In-Reply-To: <2169@nixpkgs.nixlore.dev>
References: <2169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2169#issuecomment-39851901
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more thing:
`availableKernelModules` should contain only those modules that are really necessary in initrd, right? So, working keyboard is a must have, while all the other modules in `/proc/modules` are likely useless.
