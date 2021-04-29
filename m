From: "yvt" <yvt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fixing ue4 package
Date: Thu, 29 Apr 2021 13:07:54 +0000
Message-ID: <17162.c829222839@nixpkgs.nixlore.dev>
In-Reply-To: <17162@nixpkgs.nixlore.dev>
References: <17162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17162#issuecomment-829222839
X-GitHub-Login: yvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to 4.26.2: https://github.com/yvt/nixpkgs/commit/d2da6c4840e9104c088acbd6ed429b85fc306596

The splash screen is not appearing any more.

```
[2021.04.29-12.57.41:964][  0]LogHAL: Error: FLinuxSplashState::InitSplashResources() : Splash screen renderer could not be created! SDL_Error: Couldn't find matching render driver
```
