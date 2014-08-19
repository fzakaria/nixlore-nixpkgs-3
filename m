From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11 updated to 340.32
Date: Tue, 19 Aug 2014 06:40:26 +0000
Message-ID: <3665.c52595819@nixpkgs.nixlore.dev>
In-Reply-To: <3665@nixpkgs.nixlore.dev>
References: <3665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3665#issuecomment-52595819
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I found out what my original problem was, I didn't reboot so the kernel module was different version than the driver. After a reboot this works fine!
