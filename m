From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wire-desktop: Fix StartupWMClass
Date: Tue, 24 Mar 2020 12:49:48 +0000
Message-ID: <83274.c603219289@nixpkgs.nixlore.dev>
In-Reply-To: <83274@nixpkgs.nixlore.dev>
References: <83274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83274#issuecomment-603219289
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using Wayland on 19.09 and without this change I always get a detached window
![Wire 2020-03-24 at 10 32 54](https://user-images.githubusercontent.com/628387/77427217-4d910500-6dd6-11ea-98a6-ac446ad55fe5.png)

With this change that goes away
