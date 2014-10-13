From: "ellis" <ellis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] New package: lxqt 0.7
Date: Mon, 13 Oct 2014 18:21:18 +0000
Message-ID: <4347.c58933322@nixpkgs.nixlore.dev>
In-Reply-To: <4347@nixpkgs.nixlore.dev>
References: <4347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4347#issuecomment-58933322
X-GitHub-Login: ellis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Fuuzetsu, I have no idea why they got dragged in -- I didn't see them when I rebased.  I'll try to fix it, but it'll probably take some time for me to explore these dark corners of git.

@bjornfor, lxqt requires the patch to qt48 in order to execute, so I'd rather not separate the patches if not really necessary...?
