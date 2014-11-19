From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing /run/opengl-driver/lib/dri/vboxvideo_dri.so
Date: Wed, 19 Nov 2014 17:22:35 +0000
Message-ID: <5051.c63677788@nixpkgs.nixlore.dev>
In-Reply-To: <5051@nixpkgs.nixlore.dev>
References: <5051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5051#issuecomment-63677788
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah sorry it seems that there's no vboxdriver at all after the upgrade to nixpkgs master, that is under `/run/opengl-driver/lib/dri/` there's no vboxvideo. However after the switch X seemed to have started and uses the VBoxVideo driver. The gl DRI is missing.
