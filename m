From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: no validation on systemd timer during build time
Date: Fri, 16 Sep 2016 21:35:02 +0000
Message-ID: <18594.c247714657@nixpkgs.nixlore.dev>
In-Reply-To: <18594@nixpkgs.nixlore.dev>
References: <18594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18594#issuecomment-247714657
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I did some more testing here. Looks like there is no validation for any systemd files. I'll try to make some work here and add validation.
