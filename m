From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] update xtreemfs and add nixos module
Date: Fri, 18 Sep 2015 08:18:56 +0000
Message-ID: <9839.c141378952@nixpkgs.nixlore.dev>
In-Reply-To: <9839@nixpkgs.nixlore.dev>
References: <9839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9839#issuecomment-141378952
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reviews, I will resolve those conflicts when I find time, today/tomorrow.
Just for the record: some of the services where crashing, I assumed that xtreemfs was configured wrong, but the firewall needed to be adjusted.. so this ports needed to be opened TCP: 32638 32636 32640 35676 35678 30638 30636 30640 and UDP: 32636 32638 32640.
