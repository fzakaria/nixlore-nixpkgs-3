From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-daemon: Add CPU and IO weight options
Date: Sun, 11 Jun 2017 19:17:05 +0000
Message-ID: <26520.c307650264@nixpkgs.nixlore.dev>
In-Reply-To: <26520@nixpkgs.nixlore.dev>
References: <26520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26520#issuecomment-307650264
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

20% by default, maybe?

I don't know about OSX, but using CPUWeight it'll still use any idle capacity. I'm not seeing any effect on shell usage, but... hmm, this is hard. Ideally it'd depend on which window is in focus.
