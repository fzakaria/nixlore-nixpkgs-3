From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Start session D-Bus daemon via systemd user units
Date: Fri, 02 Sep 2016 14:35:29 +0000
Message-ID: <18222.c244392455@nixpkgs.nixlore.dev>
In-Reply-To: <18222@nixpkgs.nixlore.dev>
References: <18222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18222#issuecomment-244392455
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great, about time!

However before this patch dbus was only started when X started. With this patch it might start even for server logins. Can we disable it by default and instead enable it when X is enabled?
