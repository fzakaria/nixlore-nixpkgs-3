From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installer builds derivations on host store
Date: Sun, 10 Jun 2018 12:57:46 +0000
Message-ID: <27307.c396047255@nixpkgs.nixlore.dev>
In-Reply-To: <27307@nixpkgs.nixlore.dev>
References: <27307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27307#issuecomment-396047255
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

did #34636 make it into 18.03? I'm running into this on that.
has anyone who ran into this managed to verify this fix?

edit: fwiw I got a bit further by allocating 2 GB to the boot partition rather than the 512 MB the NixOS installation instructions recommended.
