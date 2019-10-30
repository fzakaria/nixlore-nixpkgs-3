From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pympress: init at 1.2.0
Date: Wed, 30 Oct 2019 06:26:23 +0000
Message-ID: <62137.c547756404@nixpkgs.nixlore.dev>
In-Reply-To: <62137@nixpkgs.nixlore.dev>
References: <62137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62137#issuecomment-547756404
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar finally had a chance to debug this. Was a simple fix, patch needed to be `${vlc}/lib/libvlc.so.5` not `${vlc}/include/lib/libvlc.so.5`

After final review, I think this is ready to go!
