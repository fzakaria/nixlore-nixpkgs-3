From: "langfingaz" <langfingaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus-daemon expects a user "pulse", but it does not exist
Date: Wed, 20 Sep 2023 09:25:05 +0000
Message-ID: <79220.c1727330849@nixpkgs.nixlore.dev>
In-Reply-To: <79220@nixpkgs.nixlore.dev>
References: <79220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79220#issuecomment-1727330849
X-GitHub-Login: langfingaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still get this issue on NixOS 23.05:

```
U Wed Sep 20 10:31:43 2023 p4 dbus.service dbus-daemon[839]: Unknown username "nm-openconnect" in message bus configuration file
```
