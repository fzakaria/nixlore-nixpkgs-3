From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Loads qt plugin paths as registered...
Date: Sat, 22 Dec 2018 23:06:32 +0000
Message-ID: <44047.c449603022@nixpkgs.nixlore.dev>
In-Reply-To: <44047@nixpkgs.nixlore.dev>
References: <44047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44047#issuecomment-449603022
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel the status of this is as previous: in need of a review of something more knowledgeable in C/C++, and with Qt, so probably you!

It also needs a review about the use of the `nix-support` directory and the setup hooks. I think those are mostly fine, but at the time I wrote this, I definitely wasn't confident on what I wrote. There's a FIXME in the setup hook, but as I wrote in the comment in there, I'm not sure that adding a derivation's own plugin prefix to its plugin path is even required.

I'd say: review it, ask any questions you have, criticize as much as you like. It's been a while since I wrote this, I have to re-familiarize myself with the actual changes I wrote.
