From: "diamondburned" <diamondburned@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nautilus returns Operation not supported when connecting (s)ftp with gvfs.enable = true
Date: Wed, 01 May 2019 04:18:31 +0000
Message-ID: <60449.c488207406@nixpkgs.nixlore.dev>
In-Reply-To: <60449@nixpkgs.nixlore.dev>
References: <60449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60449#issuecomment-488207406
X-GitHub-Login: diamondburned
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixx at https://github.com/NixOS/nixpkgs/issues/50254#issuecomment-472432604 sadly didn't fix it for me. 

![](https://media.discordapp.net/attachments/361910177961738244/572995192299192330/unknown.png)

(same error)

I've also tried running `systemctl --user stop gvfs-daemon` and `systemctl --user start gvfs-daemon`, though that didn't work either (worth noting that I have not rebooted yet)
