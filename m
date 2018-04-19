From: "colehaus" <colehaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broadcom STA driver scan always returns 0 wireless networks
Date: Thu, 19 Apr 2018 13:32:13 +0000
Message-ID: <39151.c382736576@nixpkgs.nixlore.dev>
In-Reply-To: <39151@nixpkgs.nixlore.dev>
References: <39151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39151#issuecomment-382736576
X-GitHub-Login: colehaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strangest piece of all: Just after posting this, I reverted my configuration changes to using `broadcom_sta` again, rebooted (certainly not the first time) and find that my wireless card works even with these drivers now!

To summarize the overall sequence:
- broadcom_sta working on 17.09.
- broadcom_sta stops working after upgrade to 18.03. No amount of fiddling will fix this.
- switch to b43. Working on 18.03.
- switch back to broadcom_sta. Working on 18.03.
