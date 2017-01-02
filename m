From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spotify segfault
Date: Mon, 02 Jan 2017 17:08:28 +0000
Message-ID: <21394.c269997588@nixpkgs.nixlore.dev>
In-Reply-To: <21394@nixpkgs.nixlore.dev>
References: <21394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21394#issuecomment-269997588
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Experiencing the same issue here.

```
/run/current-system/sw/bin/spotify: /nix/store/08mdsz8xs98vk1b7ab386ygn7pnlf9p4-spotify-1.0.45.186.g3b5036d6-95/lib/spotify/libssl.so.1.0.0: no version information available (required by /run/current-system/sw/bin/spotify)
/run/current-system/sw/bin/spotify: /nix/store/08mdsz8xs98vk1b7ab386ygn7pnlf9p4-spotify-1.0.45.186.g3b5036d6-95/lib/spotify/libcrypto.so.1.0.0: no version information available (required by /run/current-system/sw/bin/spotify)
/run/current-system/sw/bin/spotify: /nix/store/3g2dmgcxwm6xxf5z2ybb7cjg430xr1js-curl-7.51.0/lib/libcurl.so.4: no version information available (required by /run/current-system/sw/bin/spotify)
/nix/store/08mdsz8xs98vk1b7ab386ygn7pnlf9p4-spotify-1.0.45.186.g3b5036d6-95/share/spotify/.spotify-wrapped: /nix/store/08mdsz8xs98vk1b7ab386ygn7pnlf9p4-spotify-1.0.45.186.g3b5036d6-95/lib/spotify/libssl.so.1.0.0: no version information available (required by /nix/store/08mdsz8xs98vk1b7ab386ygn7pnlf9p4-spotify-1.0.45.186.g3b5036d6-95/share/spotify/.spotify-wrapped)
/nix/store/08mdsz8xs98vk1b7ab386ygn7pnlf9p4-spotify-1.0.45.186.g3b5036d6-95/share/spotify/.spotify-wrapped: /nix/store/08mdsz8xs98vk1b7ab386ygn7pnlf9p4-spotify-1.0.45.186.g3b5036d6-95/lib/spotify/libcrypto.so.1.0.0: no version information available (required by /nix/store/08mdsz8xs98vk1b7ab386ygn7pnlf9p4-spotify-1.0.45.186.g3b5036d6-95/share/spotify/.spotify-wrapped)
/nix/store/08mdsz8xs98vk1b7ab386ygn7pnlf9p4-spotify-1.0.45.186.g3b5036d6-95/share/spotify/.spotify-wrapped: /nix/store/3g2dmgcxwm6xxf5z2ybb7cjg430xr1js-curl-7.51.0/lib/libcurl.so.4: no version information available (required by /nix/store/08mdsz8xs98vk1b7ab386ygn7pnlf9p4-spotify-1.0.45.186.g3b5036d6-95/share/spotify/.spotify-wrapped)
[0102/180434:ERROR:main_delegate.cc(752)] Could not load cef_extensions.pak
/proc/self/exe: /nix/store/08mdsz8xs98vk1b7ab386ygn7pnlf9p4-spotify-1.0.45.186.g3b5036d6-95/lib/spotify/libssl.so.1.0.0: no version information available (required by /proc/self/exe)
/proc/self/exe: /nix/store/08mdsz8xs98vk1b7ab386ygn7pnlf9p4-spotify-1.0.45.186.g3b5036d6-95/lib/spotify/libcrypto.so.1.0.0: no version information available (required by /proc/self/exe)
/proc/self/exe: /nix/store/3g2dmgcxwm6xxf5z2ybb7cjg430xr1js-curl-7.51.0/lib/libcurl.so.4: no version information available (required by /proc/self/exe)
[0102/180434:ERROR:main_delegate.cc(752)] Could not load cef_extensions.pak
[0102/180434:ERROR:sandbox_linux.cc(343)] InitializeSandbox() called with multiple threads in process gpu-process. 
[0102/180434:ERROR:browser_gpu_channel_host_factory.cc(131)] Failed to create channel.
[0102/180443:ERROR:PlatformKeyboardEvent.cpp(94)] Not implemented reached in static bool blink::PlatformKeyboardEvent::currentCapsLockState()
Segmentation fault
```
