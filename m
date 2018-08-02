From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP]: lightdm-web-greeter (3.0.0rc2)
Date: Thu, 02 Aug 2018 23:01:24 +0000
Message-ID: <43536.c410094145@nixpkgs.nixlore.dev>
In-Reply-To: <43536@nixpkgs.nixlore.dev>
References: <43536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43536#issuecomment-410094145
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, there was a question that *somehow disappeared?*.

> Hey ! I'm really glad someone made it, as a theme maker and NixOS user, I was currently waiting for it.
Is the package currently working ? I mean, using your nixpkgs fork on a reagular NixOS, will I be able to use the greeter correctly ?

It was tested up to lightdm-web-greeter starting. I haven't confirmed login worked, but I'm confident it should. Though this confidence is breached by the fact that the shutdown and reboot actions didn't work.

I wouldn't upstream this as-it-is to nixpkgs because of the previous reasons, things are still in development, but once they deem a release to be stable, it would be eventually updated and merged.
