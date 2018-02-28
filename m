From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: 2.2.4 -> 2.3.0
Date: Wed, 28 Feb 2018 18:20:26 +0000
Message-ID: <36133.c369333117@nixpkgs.nixlore.dev>
In-Reply-To: <36133@nixpkgs.nixlore.dev>
References: <36133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36133#issuecomment-369333117
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would suggest to disable KeePassHTTP by default:

```
CMake Warning at CMakeLists.txt:53 (message):
  KeePassHTTP support has been deprecated and will be removed in a future
  version.  Please use WITH_XC_BROWSER instead!
  For enabling / disabling network access code, WITH_XC_HTTP has been
  replaced by WITH_XC_NETWORKING.
````
