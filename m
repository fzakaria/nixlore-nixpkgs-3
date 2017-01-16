From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proper way of creating a hook for network devices?
Date: Mon, 16 Jan 2017 18:22:08 +0000
Message-ID: <21920.c272932003@nixpkgs.nixlore.dev>
In-Reply-To: <21920@nixpkgs.nixlore.dev>
References: <21920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21920#issuecomment-272932003
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One way would be to create a udev rule to stop spideroak, but I don't know if events are triggered for virtual interfaces such as ppp are creates. It is probably easier to just to use iptables and block the oakport port + ppp interface
