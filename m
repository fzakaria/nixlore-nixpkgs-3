From: "yipengsun" <yipengsun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ROOT 6.18.04 requires clang++?
Date: Tue, 24 Dec 2019 19:20:03 +0000
Message-ID: <76365.c568793532@nixpkgs.nixlore.dev>
In-Reply-To: <76365@nixpkgs.nixlore.dev>
References: <76365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76365#issuecomment-568793532
X-GitHub-Login: yipengsun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you on macOS 10.15? Because I think Apple tries to outsmart developers in this latest release and place stub executables like `clang++` in the system by default. When some one tries to launch `clang++`, a pop-up window would appear, telling you to install Apple dev tools.
