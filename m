From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Weird memory leak.
Date: Tue, 13 Mar 2018 01:00:19 +0000
Message-ID: <35963.c372511218@nixpkgs.nixlore.dev>
In-Reply-To: <35963@nixpkgs.nixlore.dev>
References: <35963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35963#issuecomment-372511218
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the issue. For some reason my desktop slideshow on KDE was taking up ridiculous amounts of RAM without reporting it in the system monitor. I have a very large image folder that it pulls from.
This is an upstream KDE issue and as such I will close this issue.
