From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_mount: change order of lines in pam_mount.conf
Date: Sun, 03 Nov 2019 10:05:37 +0000
Message-ID: <72664.c549121597@nixpkgs.nixlore.dev>
In-Reply-To: <72664@nixpkgs.nixlore.dev>
References: <72664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72664#issuecomment-549121597
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand correctly your problem is you need to change the path but it's hardcoded.
Why not add an option to let users change it?
