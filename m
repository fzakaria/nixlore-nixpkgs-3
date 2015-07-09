From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Too slow downloads from cache
Date: Thu, 09 Jul 2015 10:12:06 +0000
Message-ID: <8502.c119898765@nixpkgs.nixlore.dev>
In-Reply-To: <8502@nixpkgs.nixlore.dev>
References: <8502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8502#issuecomment-119898765
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried a new DNS of a close infrastructure (CESCA), 84.88.0.3, and I get a similar outcome.

I have checked "netstat -tnp | grep 443" to see what IPs have slow https, and what have a fast one, and it seems unrelated to the IP. I had connections to 54.230.60.122:443 at 7MB/s and some at the same IP at 15KB/s.
