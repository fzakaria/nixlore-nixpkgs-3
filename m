From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xsslock: wait until `pgrep xlock` succeeds
Date: Mon, 21 May 2018 06:49:58 +0000
Message-ID: <40810.c390568582@nixpkgs.nixlore.dev>
In-Reply-To: <40810@nixpkgs.nixlore.dev>
References: <40810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40810#issuecomment-390568582
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the i686 build passes now on Hydra. The x86 build (https://hydra.nixos.org/build/74478142) remains broken. If I understand the log correctly it times out while waiting for /dev/vda. Therefore we can be fairly sure that this is a simple Hydra issue. I’d wait and observe how the tests behave during the next builds and then we can decide whether or not to consider this fixed :)
