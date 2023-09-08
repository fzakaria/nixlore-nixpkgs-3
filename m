From: "dpolakovics" <dpolakovics@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative printer configuration fails if printer unavailable
Date: Fri, 08 Sep 2023 08:19:32 +0000
Message-ID: <78535.c1711270536@nixpkgs.nixlore.dev>
In-Reply-To: <78535@nixpkgs.nixlore.dev>
References: <78535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78535#issuecomment-1711270536
X-GitHub-Login: dpolakovics
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

i'm not sure if this fits in here, but i noticed the following with an IPP everywhere printer:
When i use it with stateless it only works when i restart the service.
At boot it becomes a "Local Raw Printer"

Without stateless it always becomes a Local Raw Printer
