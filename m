From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: add options for declarative device/folder config
Date: Sun, 05 May 2019 10:26:54 +0000
Message-ID: <59985.c489412793@nixpkgs.nixlore.dev>
In-Reply-To: <59985@nixpkgs.nixlore.dev>
References: <59985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59985#issuecomment-489412793
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This piece of configuration ends up in the following naming.
```
      folders = {
        podcasts = {
          path = "/home/palo/test-podcasts";
          id = "yvzmx-hcomd";
          devices = [ "workhorse" "schasch" "kruck" ];
        };
      };
```

![image](https://user-images.githubusercontent.com/839693/57192455-f6214680-6f30-11e9-9f5e-a1d356aa68fb.png)

I would be great if the attribute name would become the folder name (like it is for devices).
