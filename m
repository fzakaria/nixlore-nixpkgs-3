From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add setup-hook to fix darwin frameworks
Date: Fri, 10 Feb 2017 07:25:45 +0000
Message-ID: <22571.c278875938@nixpkgs.nixlore.dev>
In-Reply-To: <22571@nixpkgs.nixlore.dev>
References: <22571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22571#issuecomment-278875938
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand how all this works correctly this shouldn't be used for A in that example. But there are some libraries like `libusb` that depend on (impure) frameworks that are basically just broken. Even if they are used in a context that does not use the pure CF.
