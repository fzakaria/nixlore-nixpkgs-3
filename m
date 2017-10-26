From: "mkocha2" <mkocha2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 1 dependencies couldn't be built when nixos-rebuild
Date: Thu, 26 Oct 2017 22:09:59 +0000
Message-ID: <28099.c339815680@nixpkgs.nixlore.dev>
In-Reply-To: <28099@nixpkgs.nixlore.dev>
References: <28099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28099#issuecomment-339815680
X-GitHub-Login: mkocha2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the 17.09 channel this does not work.

```
trying https://fpdownload.adobe.com/get/flashplayer/pdc/27.0.0.170/flash_player_npapi_linux.x86_64.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
```

Flash needs to be updated since `The latest versions are 27.0.0.183 (Win, Mac & Linux).`
