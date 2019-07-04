From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `boot.cleanTmpDir=true` removes files in /tmp too late
Date: Thu, 04 Jul 2019 16:47:34 +0000
Message-ID: <4825.c508537486@nixpkgs.nixlore.dev>
In-Reply-To: <4825@nixpkgs.nixlore.dev>
References: <4825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4825#issuecomment-508537486
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAICS the buggy systemd patch is still present in NixOS 19.03 but it doesn't seem to be present in the master branch, so it should be fixed in master but not in the stable branch.

That said, I don't know whether the `nixops send-keys` feature works correctly in master or if it's broken as a result of not having the systemd patch.
