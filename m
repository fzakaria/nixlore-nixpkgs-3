From: "rantlivelintkale" <rantlivelintkale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce4 nm-connection-editor's WPA2 wifi passwords do not persist through reboots
Date: Fri, 10 Mar 2023 17:47:56 +0000
Message-ID: <27208.c1464155707@nixpkgs.nixlore.dev>
In-Reply-To: <27208@nixpkgs.nixlore.dev>
References: <27208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27208#issuecomment-1464155707
X-GitHub-Login: rantlivelintkale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know the issue is stale, but just ran to this problem myself when switching from Plasma to xfce.

Simply deleting the connection completely with `nm-connection-editor` and reconnecting fixed it. I assume this has something to do with how the passwords are saved.

Should this be documented in the wiki or elsewhere?

Not sure if this is really a problem that can be fixed upstream easily. (delete all connections if user has switched their nm connection manager?)
