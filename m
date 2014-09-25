From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remote unlocking encrypted root partition
Date: Thu, 25 Sep 2014 18:40:33 +0000
Message-ID: <4196.c56863960@nixpkgs.nixlore.dev>
In-Reply-To: <4196@nixpkgs.nixlore.dev>
References: <4196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4196#issuecomment-56863960
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens Does that functionality in nixops really work with an encrypted **root** partition?

Wouldn't both systemd and the ssh server have to be included in the initrd for it to work?
