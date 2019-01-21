From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk{2,3}-x11 fails to build on Darwin
Date: Mon, 21 Jan 2019 17:16:49 +0000
Message-ID: <54424.c456145492@nixpkgs.nixlore.dev>
In-Reply-To: <54424@nixpkgs.nixlore.dev>
References: <54424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54424#issuecomment-456145492
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So glib on darwin no longer provides the header. I'm guessing we should switch from `gtk{2,3}-x11` to `gtk{2,3}` as many places as possible, hopefully that's possible now.
