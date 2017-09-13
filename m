From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable gpg-agent replacement for ssh-agent
Date: Wed, 13 Sep 2017 21:26:46 +0000
Message-ID: <24613.c329301904@nixpkgs.nixlore.dev>
In-Reply-To: <24613@nixpkgs.nixlore.dev>
References: <24613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24613#issuecomment-329301904
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks fixed: cf. `nixos-option programs.gnupg.agent.enableSSHSupport` in NixOS 17.10.
