From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUPS Printers not found in GTK applications
Date: Fri, 11 Oct 2019 18:26:49 +0000
Message-ID: <69559.c541173731@nixpkgs.nixlore.dev>
In-Reply-To: <69559@nixpkgs.nixlore.dev>
References: <69559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69559#issuecomment-541173731
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was affected by this problem but with Chrome.

The Chrome's print dialog listed my printer but cups didn't seem to receive the print job. If I opened the "system print dialog" from Chrome's print dialog, my printer wasn't listed.

Everything seems to work if I add 'gtk3' to systemPackages.
