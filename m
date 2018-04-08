From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: printing hplip: - hp-toolbox (HP Device Manager) broken, needs pkg depends
Date: Sun, 08 Apr 2018 20:25:28 +0000
Message-ID: <37857.c379579761@nixpkgs.nixlore.dev>
In-Reply-To: <37857@nixpkgs.nixlore.dev>
References: <37857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37857#issuecomment-379579761
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try with `sudo iptables -F`, this will flush your firewall and scanning should work. I still did not find the right port to open in the firewall, to get this working without flushing iptables..
