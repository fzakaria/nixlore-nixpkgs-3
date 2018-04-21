From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify is broken
Date: Sat, 21 Apr 2018 09:24:09 +0000
Message-ID: <39208.c383280671@nixpkgs.nixlore.dev>
In-Reply-To: <39208@nixpkgs.nixlore.dev>
References: <39208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39208#issuecomment-383280671
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, here's what I found out, once connected to:
- only WiFi: crashes
- only Ethernet: crashes
- Wifi and Ethernet: works fine (could be because it chooses the 'inactive' interface?)
- none: works fine

`--force-unicast-discovery` indeed does not help.

I'm using Network Manager and am not doing this from behind a `tun` interface.
