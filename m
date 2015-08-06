From: "sorokin" <sorokin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dell XPS 13 9333 touchpad doesn't work on kernel 3.18
Date: Thu, 06 Aug 2015 20:26:22 +0000
Message-ID: <9133.c128497827@nixpkgs.nixlore.dev>
In-Reply-To: <9133@nixpkgs.nixlore.dev>
References: <9133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9133#issuecomment-128497827
X-GitHub-Login: sorokin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/proc/bus/input/devices.3.14 http://pastebin.com/h2gxz5bE
/proc/bus/input/devices.3.18 http://pastebin.com/Z0QkE4zk

Kernel just silently ignore presence of a touchpad. :-(
