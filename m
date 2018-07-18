From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: option proposal: programs.defaultBrowser = "${pkgs.firefox}/bin/firefox";
Date: Wed, 18 Jul 2018 15:49:15 +0000
Message-ID: <43733.c405979813@nixpkgs.nixlore.dev>
In-Reply-To: <43733@nixpkgs.nixlore.dev>
References: <43733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43733#issuecomment-405979813
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the use case in this case was for Eclipse, I think we should do something which Eclipse supports. Standards are great, but if the application of interest doesn't support it, it doesn't seem to solve anything. 

You could argue that someone should open a bug in Eclipse (and I would agree). However, having such an option would still be useful for the large amount of software which doesn't support such standards.

I have not checked whether Eclipse supports this particular standard, but I expect it does not.
