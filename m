From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] trezor-agent: add systemd service
Date: Wed, 27 Sep 2017 12:20:15 +0000
Message-ID: <29831.c332502780@nixpkgs.nixlore.dev>
In-Reply-To: <29831@nixpkgs.nixlore.dev>
References: <29831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29831#issuecomment-332502780
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> multi-user.target isn't a valid target for user sessions. 

ha I actually just remembered this before I went to sleep last night and
was going to fix it when I woke up (fixing now)
