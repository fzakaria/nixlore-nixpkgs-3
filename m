From: "barracuda156" <barracuda156@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (really) Package ibtool
Date: Fri, 11 Jul 2025 07:55:52 +0000
Message-ID: <39433.c3061105375@nixpkgs.nixlore.dev>
In-Reply-To: <39433@nixpkgs.nixlore.dev>
References: <39433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39433#issuecomment-3061105375
X-GitHub-Login: barracuda156
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you got access to the xibs and results you could post in the issue in the project? I can have a look, but no promises for a longer while.

I will try and update on this, thank you. Xibs are available, all projects I deal with are open-source.

For example: https://github.com/R-macos/Mac-GUI
I think the latest version which built with Xcode 3.2.6 was 1.72. After that I had to use old xibs, swapping them in (which did not work smoothly, unsurprisingly).

Also `discord-lite` which otherwise supposed to support old OS use xibs which fail to process with 3.2.6: https://github.com/dosdude1/discord-lite/issues/37
