From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable channel ist stuck, hydra eval fails (too many heap sections)
Date: Sun, 13 May 2018 21:54:53 +0000
Message-ID: <40456.c388658781@nixpkgs.nixlore.dev>
In-Reply-To: <40456@nixpkgs.nixlore.dev>
References: <40456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40456#issuecomment-388658781
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually are we sure that he stateversion is harmless? 

Yes. They're caused by nixos test VMs not having `system.nixos.stateVersion` set in their config.
I'm working on a fix. Unrelated to the eval failures, which were there for days before that warning was activated.
