From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octave: Try to use build with Qt5
Date: Tue, 11 Feb 2020 13:36:58 +0000
Message-ID: <57950.c584637415@nixpkgs.nixlore.dev>
In-Reply-To: <57950@nixpkgs.nixlore.dev>
References: <57950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57950#issuecomment-584637415
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer I'm working on enabling qt5 at these very moments. Since qt4 is deprecated both in Nixpkgs and upstream, I decided to drop the qt4 support and use qt5 or nothing by default. Plus, I'm trying to add a build with JIT enabled. Would you like to chat / join forces for this?
