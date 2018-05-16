From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt510 binaries broken on 18.03 on non-NixOS
Date: Wed, 16 May 2018 00:02:09 +0000
Message-ID: <38832.c389352073@nixpkgs.nixlore.dev>
In-Reply-To: <38832@nixpkgs.nixlore.dev>
References: <38832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38832#issuecomment-389352073
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specifically: https://github.com/qt/qtbase/blob/5.10/src/corelib/global/minimum-linux_p.h#L76

Hopefully we can disable these without much fuss.   I suppose there's the question of whether disabling their use is detrimental to users running kernels that support them... thoughts on this?

(cc @ttuegel as code owner of qt-5; sorry for the verbose path I took to get to this point :3)
