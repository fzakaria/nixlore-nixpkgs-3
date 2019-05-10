From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usb_modeswitch: fixes
Date: Fri, 10 May 2019 08:54:02 +0000
Message-ID: <60981.c491213893@nixpkgs.nixlore.dev>
In-Reply-To: <60981@nixpkgs.nixlore.dev>
References: <60981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60981#issuecomment-491213893
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you mean by "Fix kernel module probing" ?

Answer from Matrix: "there's a section in the dispatcher that checks for potential kernel features by looking at /lib/modules/$(uname -r). this won't work as is, but I don't have a plan for how to fix it yet"
