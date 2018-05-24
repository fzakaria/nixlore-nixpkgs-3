From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dnscrypt-proxy module points at non-existing manpage
Date: Thu, 24 May 2018 14:23:51 +0000
Message-ID: <41021.c391733800@nixpkgs.nixlore.dev>
In-Reply-To: <41021@nixpkgs.nixlore.dev>
References: <41021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41021#issuecomment-391733800
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda You should not close this issue, because it is a bug. If a module documents something, it should deliver on that. 

Either the documentation should include the string `You need to add dnscrypt-proxy to your environment.systemPackages for the man page to be available.` or the module should be fixed to put dnscrypt-proxy into environment.systemPackages.

I see the above two as resolutions to this problem. There might be other resolutions, but closing this issue is not one of them. It's not productive to close valid bugs.
