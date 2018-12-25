From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rebuild causes sudo to be required to adjust screen brightness
Date: Tue, 25 Dec 2018 22:27:05 +0000
Message-ID: <14168.c449876921@nixpkgs.nixlore.dev>
In-Reply-To: <14168@nixpkgs.nixlore.dev>
References: <14168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14168#issuecomment-449876921
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tcosmo we have already determined the exact cause in https://github.com/NixOS/nixpkgs/issues/14168#issuecomment-381759563. Unfortunately, the [solution](https://github.com/NixOS/nixpkgs/issues/14168#issuecomment-422948774) is non-trivial and ugly due to the way `gnome-settings-daemon` is designed (non-restartable).
