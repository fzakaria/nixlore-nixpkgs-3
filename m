From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 20.03 will not power off on Ryzen 1700x
Date: Thu, 30 Apr 2020 09:00:48 +0000
Message-ID: <86360.c621708047@nixpkgs.nixlore.dev>
In-Reply-To: <86360@nixpkgs.nixlore.dev>
References: <86360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86360#issuecomment-621708047
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So as far as I can see systemd reaches the end of its shutdown procedure and then the screen goes black. So I don't think it's rngd hanging in my case.

I will try a newer kernel
