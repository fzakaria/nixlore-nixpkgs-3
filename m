From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Awesome Window Manager appends same options to command line upon restarts
Date: Fri, 26 Apr 2019 07:01:40 +0000
Message-ID: <60229.c486949590@nixpkgs.nixlore.dev>
In-Reply-To: <60229@nixpkgs.nixlore.dev>
References: <60229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60229#issuecomment-486949590
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. I am not sure about actual consequences of this behavior, but it seems to worth a fix.

Would using `makeWrapper` directly rather than `wrapProgram` help?
