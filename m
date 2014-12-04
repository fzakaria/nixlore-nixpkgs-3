From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium dev 37.0.2054.3 crashes on print
Date: Thu, 04 Dec 2014 16:01:08 +0000
Message-ID: <3219.c65654156@nixpkgs.nixlore.dev>
In-Reply-To: <3219@nixpkgs.nixlore.dev>
References: <3219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3219#issuecomment-65654156
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, Chrome 39 and Chrome 40 (built on 5c9de384886667d487a109b615901e3ede02563a) definitely still crash here. They start showing the canvas for the print-panel, then crash with a segfault.
