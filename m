From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Agda 2.6.1 slow at loading primitive modules
Date: Sun, 17 May 2020 13:35:53 +0000
Message-ID: <83864.c629800196@nixpkgs.nixlore.dev>
In-Reply-To: <83864@nixpkgs.nixlore.dev>
References: <83864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83864#issuecomment-629800196
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't had chance to test the new stuff, but this issue probably should be closed anyway, as it's being worked on upstream (https://github.com/agda/agda/pull/4616). I'm doing fine now using the workaround of adding option `--local-interfaces`.
