From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon keyboard input (mostly) ignored
Date: Fri, 12 Jul 2019 07:16:25 +0000
Message-ID: <64641.c510776703@nixpkgs.nixlore.dev>
In-Reply-To: <64641@nixpkgs.nixlore.dev>
References: <64641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64641#issuecomment-510776703
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep after looking at that log it's very indicative that gala crashes instantly 
(perhaps related to monitor setup, only a guess since it's currently problematic)

Can you enable `systemd.coredump.enable` and see if you can get a coredump?
