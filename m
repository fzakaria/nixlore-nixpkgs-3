From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add /usr/include to buildFHSEnv?
Date: Tue, 06 Oct 2015 10:33:21 +0000
Message-ID: <10184.c145817275@nixpkgs.nixlore.dev>
In-Reply-To: <10184@nixpkgs.nixlore.dev>
References: <10184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10184#issuecomment-145817275
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qemu-native somehow doesn't find /usr/include/X11/Xlib.h (a header pulled in by SDL).
