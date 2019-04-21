From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon uses icons and settings from previous GNOME session
Date: Sun, 21 Apr 2019 23:27:53 +0000
Message-ID: <59982.c485290216@nixpkgs.nixlore.dev>
In-Reply-To: <59982@nixpkgs.nixlore.dev>
References: <59982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59982#issuecomment-485290216
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pantheon has the exact code hidden that would fix this instantly https://github.com/elementary/switchboard-plug-about/blob/eb81a4a69e4ffde0995f4e64e8089d9aae1dd78b/src/Plug.vala#L306

Simply open `Switchboard` and go to the `About` plug and select
![Screenshot from 2019-04-21 19 27 00](https://user-images.githubusercontent.com/28888242/56476810-75ac1180-646b-11e9-9d0f-bcfab51a564f.png)
The desired effect should be immediate.
