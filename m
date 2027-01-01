From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: Disable pie if -static-pie/pie is broken
Date: Fri, 01 Jan 2027 06:41:02 +0000
Message-ID: <500039.c8275078086@nixpkgs.nixlore.dev>
In-Reply-To: <500039@nixpkgs.nixlore.dev>
References: <500039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500039#issuecomment-8275078086
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101064102.WOq9RgGixRt-0Z6EmBGi6hTT71Evbt2o3bwdc8s_hDg@z>

~~Not yet,~~ I had an idea: Make a runtime test with the ~~meson~~ emulator thingy.

~~(The emulator is already required because of glib, so this does not increase the build-time closure size.)~~ Hmm maybe not
