From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtutilities: init at 5.13.0
Date: Sat, 13 Jul 2019 17:42:44 +0000
Message-ID: <64570.c511140802@nixpkgs.nixlore.dev>
In-Reply-To: <64570@nixpkgs.nixlore.dev>
References: <64570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64570#issuecomment-511140802
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I guess I solved only the first issue - where I've had the `callPackage` called twice. Is it crucial to have `qtutilities` both defined under the `libsForQt${version}` attributes and both in the root level attribute? I won't mind adding that as you wish but I'd like to understand. It's just that [this part of the manual](https://nixos.org/nixpkgs/manual/#ssec-qt-applications) says this should be done only for applications and this is a library.
