From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build libinput to look for local quirks in /etc
Date: Sat, 26 Oct 2019 16:34:31 +0000
Message-ID: <70520.c546618498@nixpkgs.nixlore.dev>
In-Reply-To: <70520@nixpkgs.nixlore.dev>
References: <70520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70520#issuecomment-546618498
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even if this *isn't* philosophically the right solution, we need *some* way to add libinput quirks locally. Right now I can't use my double-click button on my RollerMouse Free3 because upstream [does not have it in quirks yet](https://gitlab.freedesktop.org/libinput/libinput/merge_requests/319), and the quirks mechanism in NixOS is broken.

Unfortunately that means that it is currently a pain (quite literally, ergonomically) to use my mouse. I'm dependent on the functioning of that button to reduce my RSI issues.

What needs to happen to get *some* sort of solution applied here ASAP?
