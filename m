From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: Idempotency problem
Date: Sat, 25 Aug 2018 09:35:51 +0000
Message-ID: <45113.c415956780@nixpkgs.nixlore.dev>
In-Reply-To: <45113@nixpkgs.nixlore.dev>
References: <45113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45113#issuecomment-415956780
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce this either with a system service, @coretemp is that a user service? That would be fixed by #44990 as @jtojnar mentioned.
