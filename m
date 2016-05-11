From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: reintroduce sshd uid (fixes #10088)
Date: Wed, 11 May 2016 22:12:29 +0000
Message-ID: <15391.c218606060@nixpkgs.nixlore.dev>
In-Reply-To: <15391@nixpkgs.nixlore.dev>
References: <15391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15391#issuecomment-218606060
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, this is not a very satisfying solution; is there no other way to ensure that the files created by the duosec module are readable by the sshd uid?
