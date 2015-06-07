From: "KaiSforza" <KaiSforza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: make a python package
Date: Sun, 07 Jun 2015 19:24:00 +0000
Message-ID: <8209.c109789966@nixpkgs.nixlore.dev>
In-Reply-To: <8209@nixpkgs.nixlore.dev>
References: <8209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8209#issuecomment-109789966
X-GitHub-Login: KaiSforza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails because it builds for all pythons now and that throws a lot of 'strip' warnings so it goes over the log size limit.
