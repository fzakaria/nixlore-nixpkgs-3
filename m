From: "corbolais" <corbolais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireguard - waiting for DNS before trying to start the interface
Date: Tue, 02 Jul 2024 08:44:52 +0000
Message-ID: <30459.c2202341664@nixpkgs.nixlore.dev>
In-Reply-To: <30459@nixpkgs.nixlore.dev>
References: <30459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30459#issuecomment-2202341664
X-GitHub-Login: corbolais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just found this https://github.com/sis2022/wireguard-dynip-update seems to be working quite reliably since I started using it a week ago. Running it on a handful of hosts now I got no more connection issues, yay!
If it stays that way, I'm a happy camper. 

It's cronjobbed quite tightly by default but I found it to be a no-brainer and it is easily rescheduled less often if need be.
