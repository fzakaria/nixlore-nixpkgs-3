From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium update on NixOS 17.09 breaks Ctrl-C (copy)
Date: Thu, 22 Mar 2018 13:54:29 +0000
Message-ID: <37314.c375314040@nixpkgs.nixlore.dev>
In-Reply-To: <37314@nixpkgs.nixlore.dev>
References: <37314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37314#issuecomment-375314040
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, I think `tests.chromium` NixOS test uses Ctrl-c to copy the sandbox information. Does Ctrl-a Ctrl-c fail when used on `chrome://sandbox`? Does the NixOS test fail?

(works for me on master)
