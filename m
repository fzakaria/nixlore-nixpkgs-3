From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make fail2ban work again
Date: Fri, 18 Dec 2015 09:45:40 +0000
Message-ID: <11683.c165731954@nixpkgs.nixlore.dev>
In-Reply-To: <11683@nixpkgs.nixlore.dev>
References: <11683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11683#issuecomment-165731954
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok great @domenkozar that explains it. I have changed it to use that workaround. However this `setup.py` was not as easy to sed, so there is a `postInstall` cleanup.
