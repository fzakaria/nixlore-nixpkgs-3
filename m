From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] fhs-chrootenv: XDG_RUNTIME_DIR needed for pulseaudio
Date: Sat, 14 Sep 2013 07:30:46 +0000
Message-ID: <962.c24438671@nixpkgs.nixlore.dev>
In-Reply-To: <962@nixpkgs.nixlore.dev>
References: <962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/962#issuecomment-24438671
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No that's the bug. I've locally changed it to XDG_RUNTIME_DIR="$XDG_RUNTIME_DIR" but then I need to use sudo -E... I think I actually want to create a setuid program for steam that loads the environment and immediately drops the privileges and therefore knows all the environment vars.
