From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spotify segfault
Date: Mon, 02 Jan 2017 17:26:50 +0000
Message-ID: <21394.c269999397@nixpkgs.nixlore.dev>
In-Reply-To: <21394@nixpkgs.nixlore.dev>
References: <21394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21394#issuecomment-269999397
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see spotify was updated in master and I just tried that version. After starting there is a very long delay where nothing happens and I thought it had already crashed. Then the login window shows up and after trying to enter any credentials it crashes again:

```
./result/bin/spotify: /nix/store/0izgl38h5l618hkrv5434kmvrrzn21h5-spotify-1.0.45.186.g3b5036d6-95/lib/spotify/libssl.so.1.0.0: no version information available (required by ./result/bin/spotify)
./result/bin/spotify: /nix/store/0izgl38h5l618hkrv5434kmvrrzn21h5-spotify-1.0.45.186.g3b5036d6-95/lib/spotify/libcrypto.so.1.0.0: no version information available (required by ./result/bin/spotify)
./result/bin/spotify: /nix/store/vbkx0zgblm9bd4d9id2rd42a09znk12v-curl-7.51.0/lib/libcurl.so.4: no version information available (required by ./result/bin/spotify)
/nix/store/0izgl38h5l618hkrv5434kmvrrzn21h5-spotify-1.0.45.186.g3b5036d6-95/share/spotify/.spotify-wrapped: /nix/store/0izgl38h5l618hkrv5434kmvrrzn21h5-spotify-1.0.45.186.g3b5036d6-95/lib/spotify/libssl.so.1.0.0: no version information available (required by /nix/store/0izgl38h5l618hkrv5434kmvrrzn21h5-spotify-1.0.45.186.g3b5036d6-95/share/spotify/.spotify-wrapped)
/nix/store/0izgl38h5l618hkrv5434kmvrrzn21h5-spotify-1.0.45.186.g3b5036d6-95/share/spotify/.spotify-wrapped: /nix/store/0izgl38h5l618hkrv5434kmvrrzn21h5-spotify-1.0.45.186.g3b5036d6-95/lib/spotify/libcrypto.so.1.0.0: no version information available (required by /nix/store/0izgl38h5l618hkrv5434kmvrrzn21h5-spotify-1.0.45.186.g3b5036d6-95/share/spotify/.spotify-wrapped)
/nix/store/0izgl38h5l618hkrv5434kmvrrzn21h5-spotify-1.0.45.186.g3b5036d6-95/share/spotify/.spotify-wrapped: /nix/store/vbkx0zgblm9bd4d9id2rd42a09znk12v-curl-7.51.0/lib/libcurl.so.4: no version information available (required by /nix/store/0izgl38h5l618hkrv5434kmvrrzn21h5-spotify-1.0.45.186.g3b5036d6-95/share/spotify/.spotify-wrapped)
[0102/182332:ERROR:main_delegate.cc(752)] Could not load cef_extensions.pak
/proc/self/exe: /nix/store/0izgl38h5l618hkrv5434kmvrrzn21h5-spotify-1.0.45.186.g3b5036d6-95/lib/spotify/libssl.so.1.0.0: no version information available (required by /proc/self/exe)
/proc/self/exe: /nix/store/0izgl38h5l618hkrv5434kmvrrzn21h5-spotify-1.0.45.186.g3b5036d6-95/lib/spotify/libcrypto.so.1.0.0: no version information available (required by /proc/self/exe)
/proc/self/exe: /nix/store/vbkx0zgblm9bd4d9id2rd42a09znk12v-curl-7.51.0/lib/libcurl.so.4: no version information available (required by /proc/self/exe)
Fontconfig warning: line 146: blank doesn't take any effect anymore. please remove it from your fonts.conf
[0102/182332:ERROR:main_delegate.cc(752)] Could not load cef_extensions.pak
```
