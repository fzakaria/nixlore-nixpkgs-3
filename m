From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Refactor NVidia drivers
Date: Tue, 31 Jan 2017 20:08:55 +0000
Message-ID: <22304.c276477138@nixpkgs.nixlore.dev>
In-Reply-To: <22304@nixpkgs.nixlore.dev>
References: <22304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22304#issuecomment-276477138
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, I think there are also more drivers that won't support `libglvnd` any time soon (maybe VMware/some other proprietary VMs?) so we can't drop `LD_LIBRARY_PATH` support altogether, but waiting for Mesa and some distro to make the move first seems a good idea. Then we can at least link everything to `libglvnd`.
