From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cnijfilter: add 3.80
Date: Thu, 16 Apr 2020 11:10:51 +0000
Message-ID: <65469.c614584658@nixpkgs.nixlore.dev>
In-Reply-To: <65469@nixpkgs.nixlore.dev>
References: <65469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65469#issuecomment-614584658
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added the printer via CUPS and inserted `ipp://192.168.123.45/ipp/` as the address (where `123.45` is the local address it assigned to the printer over DHCP I believe). I could select the correct driver. But when I print anything it shows the job as completed and claims it had 0 pages. (And it didn't print.)
