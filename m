From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/atd : remove non-deterministic test of batch command
Date: Thu, 22 Mar 2018 07:58:35 +0000
Message-ID: <37507.c375209686@nixpkgs.nixlore.dev>
In-Reply-To: <37507@nixpkgs.nixlore.dev>
References: <37507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37507#issuecomment-375209686
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I noticed there was some Hydra failure but didn't understand why. Actually, I still don't understand why. The batch command is run in the VM / guest, which has a separate "load" metric from the host.
