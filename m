From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httpie: 1.0.3 -> 2.0.0
Date: Wed, 15 Jan 2020 15:33:25 +0000
Message-ID: <77722.c574714055@nixpkgs.nixlore.dev>
In-Reply-To: <77722@nixpkgs.nixlore.dev>
References: <77722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77722#issuecomment-574714055
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the problem is that httpie now use a virtual env (venv) which is not set up or it's missing docutils.

Should we set up that env properly or patch it out?
