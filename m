From: "MrSorcus" <MrSorcus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rssh: chroot() failed, 2: Operation not permitted
Date: Fri, 12 Oct 2018 13:05:24 +0000
Message-ID: <34654.c429318642@nixpkgs.nixlore.dev>
In-Reply-To: <34654@nixpkgs.nixlore.dev>
References: <34654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34654#issuecomment-429318642
X-GitHub-Login: MrSorcus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, i forget about this issue.
I switched to git instead of sftp chroot.
I use only openssh & mosh.
