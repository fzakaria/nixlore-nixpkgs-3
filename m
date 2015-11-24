From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Better dconf support, and removal from packages
Date: Tue, 24 Nov 2015 11:56:17 +0000
Message-ID: <11239.c159245313@nixpkgs.nixlore.dev>
In-Reply-To: <11239@nixpkgs.nixlore.dev>
References: <11239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11239#issuecomment-159245313
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as I commented in #11108 , I think we could split dconf into service and gio module.
and only wrap apps with the gio module.  this keep the ABI compatibility using about 70K (libdconfsettings.so).
