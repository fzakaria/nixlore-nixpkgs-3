From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshguard: create ipsets before starting, and clean up after stopping.
Date: Sun, 04 Aug 2019 23:26:39 +0000
Message-ID: <65995.c518044753@nixpkgs.nixlore.dev>
In-Reply-To: <65995@nixpkgs.nixlore.dev>
References: <65995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65995#issuecomment-518044753
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should also be backported to 19.03 ideally, because right now sshguard sometimes fails to start (if the race condition hits too many times, systemd stops retrying).
