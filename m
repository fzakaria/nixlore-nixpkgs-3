From: "Hodapp87" <Hodapp87@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Little Printing/CUPS Documentation for Configuration as a Print Server
Date: Fri, 17 Mar 2017 22:22:55 +0000
Message-ID: <23993.c287486041@nixpkgs.nixlore.dev>
In-Reply-To: <23993@nixpkgs.nixlore.dev>
References: <23993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23993#issuecomment-287486041
X-GitHub-Login: Hodapp87
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since I also ran into many problems with this myself, and I'm hoping that search engines (if nothing else) will find this post...

On the client side, if printing seems to hang at `Getting printer information...`, or you see `Getting printer information failed`, or `lpstat -p` says that the printer is disabled and `Print disappeared or cups-browsed shutdown`, or an application gives you that same message: Make sure `services.avahi.enable` and `services.avahi.nssmdns` are both true on the client.
