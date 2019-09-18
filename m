From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add the browser `next`
Date: Wed, 18 Sep 2019 14:56:51 +0000
Message-ID: <68453.c532723468@nixpkgs.nixlore.dev>
In-Reply-To: <68453@nixpkgs.nixlore.dev>
References: <68453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68453#issuecomment-532723468
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Next only starts for me if I run it with `$ export $(dbus-launch) && next`. Additionally, when launched I only get blank windows.

The first part happens, I guess many people have a DBus session in a typical situation — we could wrap it like LibreOffice is to auto-launch a DBus session unless present. The second is more interesting question…
