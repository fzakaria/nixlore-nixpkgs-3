From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Udisks2 xfce
Date: Fri, 26 Apr 2013 09:06:47 +0000
Message-ID: <441.c17062688@nixpkgs.nixlore.dev>
In-Reply-To: <441@nixpkgs.nixlore.dev>
References: <441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441#issuecomment-17062688
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe it was about authorization: to manipulate with USB volumes you have to be in a session that is _physically_ at the computer. ConsoleKit used to track that, now it's systemd through polkit (probably, I don't know much about this).
