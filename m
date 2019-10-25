From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pycurl test multi_memory_mgmt_test.py fails on 19.09 upgrade
Date: Fri, 25 Oct 2019 12:51:10 +0000
Message-ID: <71975.c546340907@nixpkgs.nixlore.dev>
In-Reply-To: <71975@nixpkgs.nixlore.dev>
References: <71975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71975#issuecomment-546340907
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I was able to build `python3.pkgs.pycurl` on the `nixos-19.09` branch with success. However it wasn't cached from hydra, which does make me think this particular test is being flaky with timing related issues etc.
