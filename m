From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extension-ms-python-python: Init at 0.8.0
Date: Sat, 25 Nov 2017 15:34:20 +0000
Message-ID: <31221.c346947625@nixpkgs.nixlore.dev>
In-Reply-To: <31221@nixpkgs.nixlore.dev>
References: <31221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31221#issuecomment-346947625
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

url returns 404:

```
trying https://donjayamanne.gallery.vsassets.io/_apis/public/gallery/publisher/donjayamanne/extension/python/0.7.0/assetbyname/Microsoft.VisualStudio.Services.VSIXPackage
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:--  0:00:06 --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download donjayamanne-python.zip from any mirror
builder for '/nix/store/ji9mhba1i28545kj3gk0d2fl132havr9-donjayamanne-python.zip.drv' failed with exit code 1
cannot build derivation '/nix/store/f7ijlwhl8p7i48wr4fjm942yzf4g6qm9-vscode-extension-donjayamanne-python-0.7.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/f7ijlwhl8p7i48wr4fjm942yzf4g6qm9-vscode-extension-donjayamanne-python-0.7.0.drv' failed
```
