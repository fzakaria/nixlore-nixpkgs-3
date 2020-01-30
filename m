From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.gnome3: port to python
Date: Thu, 30 Jan 2020 11:15:38 +0000
Message-ID: <76157.c580206013@nixpkgs.nixlore.dev>
In-Reply-To: <76157@nixpkgs.nixlore.dev>
References: <76157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76157#issuecomment-580206013
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, with new logging I can see what test exactly failed:
```
The following tests have failed:
 - Test "Login to GNOME with GDM" failed with error: "retrieving systemctl info for unit "default.target" under user "alice" failed with exit code 1"
cleaning up
```


maybe https://github.com/NixOS/nixpkgs/pull/76157/commits/e4b5bc179a953df2659e3f94960985d4c19b4368 does the trick on ofborg too.
