From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra serves GHC 7.8.x binaries for Darwin that contain a broken Haddock executable
Date: Thu, 23 Oct 2014 13:57:21 +0000
Message-ID: <2689.c60242167@nixpkgs.nixlore.dev>
In-Reply-To: <2689@nixpkgs.nixlore.dev>
References: <2689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2689#issuecomment-60242167
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I don't understand is this: If people build GHC locally on their Darwin machines, the resulting binary seems to work fine. Only Hydra builds this broken binary. These symptoms don't match a Darwin CPP mishap, IMHO, because then other Dawin users should see the same phenomenon on their machines.

I don't know ... I guess I'll have to think about this some more. We need a way to test that patch on Hydra. If it helps remedy this issue, then I guess it's better than nothing!
