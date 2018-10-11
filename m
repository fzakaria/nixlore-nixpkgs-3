From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rmilter should not be enabled with Rspamd by default
Date: Thu, 11 Oct 2018 16:11:32 +0000
Message-ID: <48011.c429017188@nixpkgs.nixlore.dev>
In-Reply-To: <48011@nixpkgs.nixlore.dev>
References: <48011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48011#issuecomment-429017188
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least master haven't any references from rspamd to rmilter.
We definelly had have code, which enable rmilter, when rspamd enabled. But it removed now.
I looking into it (because it a bug, but I also want decomission rmilter as well ;)
