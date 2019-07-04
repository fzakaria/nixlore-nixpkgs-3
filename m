From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager: Can't connect to VPN
Date: Thu, 04 Jul 2019 01:07:53 +0000
Message-ID: <64259.c508301938@nixpkgs.nixlore.dev>
In-Reply-To: <64259@nixpkgs.nixlore.dev>
References: <64259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64259#issuecomment-508301938
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you use `Store the password for all users`? @davidak 
![Screenshot from 2019-07-03 21 06 12](https://user-images.githubusercontent.com/28888242/60632948-6d127880-9dd6-11e9-9821-2aa08a639740.png)

Otherwise I wouldn't work for me. I believe this is because `gnome-keyring` isn't functioning in Pantheon.

@angristan Does it work for you if you don't use `Store the password for all users`?
