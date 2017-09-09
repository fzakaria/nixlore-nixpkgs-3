From: "silverhook" <silverhook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] skanlite: init at 2.0.1
Date: Sat, 09 Sep 2017 22:30:11 +0000
Message-ID: <29060.c328307229@nixpkgs.nixlore.dev>
In-Reply-To: <29060@nixpkgs.nixlore.dev>
References: <29060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29060#issuecomment-328307229
X-GitHub-Login: silverhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried it on 17.09 and it builds and scans fine. Thank you :)

The only issue I had was that I had to revert the sha265 for the sane-backends 1.0.27 for it to install.
