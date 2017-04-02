From: "ntruessel" <ntruessel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Roccat Ryos Keyboard not Working During Early Boot
Date: Sun, 02 Apr 2017 09:09:14 +0000
Message-ID: <24557.c290974285@nixpkgs.nixlore.dev>
In-Reply-To: <24557@nixpkgs.nixlore.dev>
References: <24557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24557#issuecomment-290974285
X-GitHub-Login: ntruessel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed. Manually adding `hid_roccat_ryos` to `boot.initrd.availableKernelModules` does the trick for me. However I feel like this should not be something I have to do manually.
