From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Weird DBUS_SESSION_BUS_ADDRESS breaks applications that use dbus
Date: Wed, 11 Sep 2019 13:36:03 +0000
Message-ID: <68498.c530383411@nixpkgs.nixlore.dev>
In-Reply-To: <68498@nixpkgs.nixlore.dev>
References: <68498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68498#issuecomment-530383411
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the dbus-launch man page:
> (The bus address variable contains a comma-separated list of addresses to try.)

But that seems surprising given the normal value, eg. something like `unix:abstract=/tmp/dbus-$xxx,guid=$yyy`
