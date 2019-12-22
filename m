From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] golden-cheetah: Add libusb (ANT+ sensors), 3.5-DEV1903 -> 3.5-RC2X
Date: Sun, 22 Dec 2019 18:36:01 +0000
Message-ID: <76172.r335665115@nixpkgs.nixlore.dev>
In-Reply-To: <76172@nixpkgs.nixlore.dev>
References: <76172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76172#pullrequestreview-335665115
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, could we add
```
substituteInPlace src/gcconfig.pri \
  --replace "#DEFINES += NOWEBKIT" "DEFINES += NOWEBKIT"
```
And replace `qtwebkit` with `qtwebengine`?
