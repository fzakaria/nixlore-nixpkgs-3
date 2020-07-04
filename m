From: "zeratax" <zeratax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [steam] Steam Remote Play Together no longer works; libtier0_s.so missing
Date: Sat, 04 Jul 2020 20:26:27 +0000
Message-ID: <86257.c653808542@nixpkgs.nixlore.dev>
In-Reply-To: <86257@nixpkgs.nixlore.dev>
References: <86257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86257#issuecomment-653808542
X-GitHub-Login: zeratax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ashkitten I have the same issue, as in client can connect to my session and keyboard/mouse works, but controller is only visible, but no input is being detected.
with a steam controller it's even possible to navigate the steam overlay, but it's impossible to control any game.
 
Is there an issue for this already, otherwise would probably make sense to create a separate issue?

Here is the same thing happening on other distros:
- https://github.com/ValveSoftware/steam-for-linux/issues/7052#issuecomment-618064470
- https://github.com/ValveSoftware/steam-for-linux/issues/6971#issuecomment-649111304
- https://github.com/ValveSoftware/steam-for-linux/issues/6951 several users in this thread also seem to experience this.

So to clarify a Windows 10 remote session connecting to my NixOS session with:
- Mouse/Keyboard -> works perfectly
- Xbox Controller -> nothing works
- Steam Controller -> only navigating steam overlay works, KDE controller options display inputs, but game doesn't detect anything
