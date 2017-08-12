From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_attribute_=E2=80=98localtime=E2=80=99_missing_(cron_service?= =?utf-8?q?)?=
Date: Sat, 12 Aug 2017 09:31:14 +0000
Message-ID: <28116.c321969019@nixpkgs.nixlore.dev>
In-Reply-To: <28116@nixpkgs.nixlore.dev>
References: <28116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28116#issuecomment-321969019
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you edit the issue title to mention cron?

I've just found out that we can probably use a [.path unit](https://www.freedesktop.org/software/systemd/man/systemd.path.html) to watch /etc/localtime and restart services as appropriate.
