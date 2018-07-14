From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qutebrowser: H.264 videos don't work
Date: Sat, 14 Jul 2018 14:38:12 +0000
Message-ID: <43363.c405027590@nixpkgs.nixlore.dev>
In-Reply-To: <43363@nixpkgs.nixlore.dev>
References: <43363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43363#issuecomment-405027590
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quite possible you're running an old version of `qtwebengine` without proprietary codec support, try installing `qt5.qtwebengine` from `nixos-unstable` 

Related: #36729
