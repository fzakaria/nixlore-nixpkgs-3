From: "mawis" <mawis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suspend to RAM does not work
Date: Fri, 13 Mar 2020 17:35:54 +0000
Message-ID: <78286.c598836329@nixpkgs.nixlore.dev>
In-Reply-To: <78286@nixpkgs.nixlore.dev>
References: <78286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78286#issuecomment-598836329
X-GitHub-Login: mawis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem since I upgraded to NixOS 20.03beta. It was working perfectly on NixOS 19.09 before I did the upgrade.

I also noticed that while the computer wakes up after about a second, it goes to sleep correctly, if I run `systemctl suspend` a second time.
