From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightdm appears to have a dependency on accounts service
Date: Tue, 28 Apr 2015 23:01:15 +0000
Message-ID: <7621.c97254018@nixpkgs.nixlore.dev>
In-Reply-To: <7621@nixpkgs.nixlore.dev>
References: <7621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7621#issuecomment-97254018
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you using gnome?
On Apr 28, 2015 3:51 PM, "Tim Williams" notifications@github.com wrote:

> Just tried installing unstable and the lightdm display manager fails to
> start with:
> 
> "WARNING: Error getting user list from org.freedesktop.Accounts:
> GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name
> org.freedesktop.Accounts was not provided by any .service"
> 
> Adding "services.accounts-daemon.enable=true", fixes the issue. Should
> this be a dependency of lighted?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/7621.
