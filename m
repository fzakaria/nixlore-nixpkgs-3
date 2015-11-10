From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Support network in initrd and entering LUKS passphrase via SSH
Date: Tue, 10 Nov 2015 14:22:05 +0000
Message-ID: <10460.c155433336@nixpkgs.nixlore.dev>
In-Reply-To: <10460@nixpkgs.nixlore.dev>
References: <10460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10460#issuecomment-155433336
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One idea is to use different non-standard port for SSH in stage-1. This way if I remember correctly it would count as a different "host" in OpenSSH's `known_hosts` sense, allowing for a different key.
