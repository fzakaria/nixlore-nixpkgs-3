From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gqrx: 2.5.3 -> 2.6.1
Date: Mon, 17 Jul 2017 22:28:30 +0000
Message-ID: <24577.c315903625@nixpkgs.nixlore.dev>
In-Reply-To: <24577@nixpkgs.nixlore.dev>
References: <24577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24577#issuecomment-315903625
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ended up doing the qgroundcontrol trick: https://github.com/bjornfor/nixpkgs/commit/acdb0e0c1bdf89e6ed635202c6cf8b481a30c4cd. (Now the menu bar has buttons with icons.)

The question is whether that is any better than using propagatedUserEnvPkgs.
