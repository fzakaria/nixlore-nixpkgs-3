From: "KATt33" <KATt33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: raspberry pi doesn't boot without monitor attached
Date: Tue, 02 Jun 2026 00:51:59 +0000
Message-ID: <70230.c4597718921@nixpkgs.nixlore.dev>
In-Reply-To: <70230@nixpkgs.nixlore.dev>
References: <70230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70230#issuecomment-4597718921
X-GitHub-Login: KATt33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am sorry for reopening this topic again but people should have access to the resolution. 
I can verify this issue on the raspi 5 and manually adding the line `hdmi_force_hotplug=1` to `/boot/firmware/config.txt` still works. (The file location was moved inside the OS.)
