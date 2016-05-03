From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Service Jenkins fails to start (timeout, killed by systemd)
Date: Tue, 03 May 2016 18:57:54 +0000
Message-ID: <14991.c216630577@nixpkgs.nixlore.dev>
In-Reply-To: <14991@nixpkgs.nixlore.dev>
References: <14991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14991#issuecomment-216630577
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not much of a systemd expert, but if the intention is that systemd reflects some kind of useful status, then that's what should be integrated via some hooks. 

I do also agree that this would not be in the scope of this issue.

From @coreyoconnor's reaction, 3 does put a nail in the coffin of this particular feature.  

I would probably never depend on systemd completely, but it would be nice if one could depend on it for such notifications. 

With @bjornfor's suggestions, I got it running.
