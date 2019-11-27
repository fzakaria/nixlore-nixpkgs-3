From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Mutter eglstreams
Date: Wed, 27 Nov 2019 05:26:13 +0000
Message-ID: <70295.c558934819@nixpkgs.nixlore.dev>
In-Reply-To: <70295@nixpkgs.nixlore.dev>
References: <70295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70295#issuecomment-558934819
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, thanks for packaging this! I tested with a GTX 1080 and it’s working for me. `echo $XDG_SESSION_TYPE` reports `wayland`, and `pgrep -l X` just reports an `Xwayland` process.
> 
> I haven’t figured out how to get `firefox-wayland` to use Wayland mode: even with `MOZ_ENABLE_WAYLAND=1`, `about:support` still reports “Window Protocol: x11”. But that might be due to upstream blacklists or something. I dunno.
> 
> Is there anything particular you want me to test?

As long as the PR was tested on these commits with this config
* https://discourse.nixos.org/t/need-gnome-3-tester-for-nvidia-eglstream-support/2904/2?u=worldofpeace

that sounds perfect. Thank you :sparkles:
