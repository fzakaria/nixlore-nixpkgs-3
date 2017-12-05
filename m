From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.stack doesn't properly have network access (when run inside Docker)
Date: Tue, 05 Dec 2017 08:17:40 +0000
Message-ID: <15168.c349229150@nixpkgs.nixlore.dev>
In-Reply-To: <15168@nixpkgs.nixlore.dev>
References: <15168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15168#issuecomment-349229150
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried with adding `--volume /etc/ssl:/etc/ssl` as well which worked.
