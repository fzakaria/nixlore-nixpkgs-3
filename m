From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Support network in initrd and entering LUKS passphrase via SSH
Date: Tue, 10 Nov 2015 14:19:18 +0000
Message-ID: <10460.c155432758@nixpkgs.nixlore.dev>
In-Reply-To: <10460@nixpkgs.nixlore.dev>
References: <10460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10460#issuecomment-155432758
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes it does, but we can't do anything about it without seriously compromising security of main SSH keys (by storing them in the Nix store _and_ unencrypted `/boot`).
