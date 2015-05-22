From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Update versions
Date: Fri, 22 May 2015 01:34:05 +0000
Message-ID: <7402.c104471501@nixpkgs.nixlore.dev>
In-Reply-To: <7402@nixpkgs.nixlore.dev>
References: <7402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7402#issuecomment-104471501
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried version `43.0.2357.64` with the current build script, but it fails with

```
gyp: Undefined variable GENERATOR_FLAVOR in /tmp/nix-build-chromium-43.0.2357.65.drv-0/chromium-source-43.0.2357.65/breakpad/breakpad.gyp
gyp: Undefined variable GENERATOR_FLAVOR in /tmp/nix-build-chromium-43.0.2357.65.drv-0/chromium-source-43.0.2357.65/third_party/protobuf/protobuf.gyp
```
