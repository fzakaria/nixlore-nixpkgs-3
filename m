From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fprintd-enroll can't use fprintd.conf
Date: Thu, 08 Nov 2018 23:25:31 +0000
Message-ID: <49872.c437193871@nixpkgs.nixlore.dev>
In-Reply-To: <49872@nixpkgs.nixlore.dev>
References: <49872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49872#issuecomment-437193871
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect that systemd might be stopping it automatically and starting it on-demand, since it's a `Type=dbus` service.
