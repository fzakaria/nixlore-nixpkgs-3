From: "glaebhoerl" <glaebhoerl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt applications fail due to xcb plugin mismatch
Date: Sat, 06 May 2017 15:52:15 +0000
Message-ID: <24256.c299648481@nixpkgs.nixlore.dev>
In-Reply-To: <24256@nixpkgs.nixlore.dev>
References: <24256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24256#issuecomment-299648481
X-GitHub-Login: glaebhoerl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...hm. I'm not 100% sure if this issue is the culprit, but I rebooted and KDE itself failed to start (error message something like "core shell components could not be found, this is a packaging problem, contact your distro"). I did `nix-env -e kolourpaint` and rebooted again and then it worked.
