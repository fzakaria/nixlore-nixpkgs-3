From: "ae-mo" <ae-mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flashplayer: download link broken (404)
Date: Wed, 02 Dec 2020 16:48:00 +0000
Message-ID: <36945.c737355340@nixpkgs.nixlore.dev>
In-Reply-To: <36945@nixpkgs.nixlore.dev>
References: <36945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36945#issuecomment-737355340
X-GitHub-Login: ae-mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a similar problem in `20.09.2106.ae47c79479a (Nightingale)`, `x86_64-linux`.

```
trying https://fpdownload.adobe.com/pub/flashplayer/pdc/32.0.0.445/flash_player_ppapi_linux.x86_64.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download source from any mirror
error: --- Error ---------------------------------------------------------------------------------------------------------------------------- nix-build
builder for '/nix/store/xbdrnhj7rwschzq69pjbyqsmj8yy2n8p-source.drv' failed with exit code 1
```
