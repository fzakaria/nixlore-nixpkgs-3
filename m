From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.03] nvidia-docker: failure to find libnvidia-ml.so on LD_LIBRARY_PATH
Date: Wed, 22 Apr 2020 16:34:35 +0000
Message-ID: <83713.c617890418@nixpkgs.nixlore.dev>
In-Reply-To: <83713@nixpkgs.nixlore.dev>
References: <83713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83713#issuecomment-617890418
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not yet, I've tried directly starting the daemon with LD_LIBRARY_PATH and LD_PRELOAD pointing to libnvidia-ml.so; I'm wondering if this would be fix by bumping the version of nvidia-container-toolkit/runc. I haven't had time yet to try updating/patching the packages.
