From: "nilsmeyer" <nilsmeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Support network in initrd and entering LUKS passphrase via SSH
Date: Thu, 21 Jul 2016 20:27:01 +0000
Message-ID: <10460.c234373413@nixpkgs.nixlore.dev>
In-Reply-To: <10460@nixpkgs.nixlore.dev>
References: <10460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10460#issuecomment-234373413
X-GitHub-Login: nilsmeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been trying to use this with an encrypted root partition, however since the SSH Keys are linked to are not accessible. I think it would be better to copy the dropbear SSH host keys to the initrd.
