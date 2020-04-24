From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOps libvirtd fails since username can't be detected
Date: Fri, 24 Apr 2020 04:32:43 +0000
Message-ID: <71157.c618795968@nixpkgs.nixlore.dev>
In-Reply-To: <71157@nixpkgs.nixlore.dev>
References: <71157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71157#issuecomment-618795968
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the time the issue was created, the bug was in `runInLinuxVM` [1]. But the new title probably makes more sense, since that was how I found it.

[1] https://github.com/nix-community/nixops-libvirtd/commit/1c29f6c716dad9ad58aa863ebc9575422459bf95#diff-379b2f3643afdd2d648411d50c054080L9
