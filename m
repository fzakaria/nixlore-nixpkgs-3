From: "progval" <progval@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.limnoria: Add optional dependencies and enable tests
Date: Mon, 07 Jun 2021 17:30:34 +0000
Message-ID: <84989.c856124251@nixpkgs.nixlore.dev>
In-Reply-To: <84989@nixpkgs.nixlore.dev>
References: <84989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84989#issuecomment-856124251
X-GitHub-Login: progval
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heh, I can't find a Darwin machine to debug, so let's mark it as broken.

How do I do it? `meta.broken = !hostPlatform.isDarwin`?
