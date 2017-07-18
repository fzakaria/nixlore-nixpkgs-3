From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE plasma broken on master
Date: Tue, 18 Jul 2017 11:22:28 +0000
Message-ID: <27461.c316034738@nixpkgs.nixlore.dev>
In-Reply-To: <27461@nixpkgs.nixlore.dev>
References: <27461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27461#issuecomment-316034738
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this is fixed by #27427 which is not yet in `master`. AFAIK the broken commits will not make it into the unstable channel because of failing tests, so that should be a safe alternative in the mean time.
