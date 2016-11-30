From: "auntieNeo" <auntieNeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teensyduino: init at 1.31
Date: Wed, 30 Nov 2016 14:57:51 +0000
Message-ID: <20807.c263893978@nixpkgs.nixlore.dev>
In-Reply-To: <20807@nixpkgs.nixlore.dev>
References: <20807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20807#issuecomment-263893978
X-GitHub-Login: auntieNeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the sha256 hash for both i686 and arm. Unfortunately, the i686 install doesn't seem to work. The GUI installer for teensyduino is stuck at the first dialog. I suspect xdotool isn't working on i686 for some reason?

Anyway, I don't have much hope for arm either, but I can't test it myself since the raspberry pi I do have is a very early (slow) model.

Can we merge this despite the problems on i686? I don't think i686 support should be a blocker here.
