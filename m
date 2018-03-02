From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infiniband-diags: init at 2.0.0
Date: Fri, 02 Mar 2018 03:57:25 +0000
Message-ID: <36152.c369813087@nixpkgs.nixlore.dev>
In-Reply-To: <36152@nixpkgs.nixlore.dev>
References: <36152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36152#issuecomment-369813087
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 I think everything is working at least to some extent... Some tools provide me useful information, some output nothing but exit(0), and some I only tested far enough to see they print a help message. 

    10000 packets transmitted, 10000 received, 0% packet loss, time 1217 ms
    rtt min/avg/max = 0.040/0.121/0.319 ms

Doesn't seem as low-latency as I was expecting though... :man_shrugging:
