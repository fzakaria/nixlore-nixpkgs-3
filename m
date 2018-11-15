From: "max-baz" <max-baz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: browserpass not working ("Error: Specified native messaging host not found.")
Date: Thu, 15 Nov 2018 20:02:17 +0000
Message-ID: <50425.c439171619@nixpkgs.nixlore.dev>
In-Reply-To: <50425@nixpkgs.nixlore.dev>
References: <50425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50425#issuecomment-439171619
X-GitHub-Login: max-baz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To clarify, the reported issue was for Chrome and/or Chromium, corresponding path is one of these instead of `~/.mozilla/native-messaging-hosts/`:

- `~/.config/google-chrome/NativeMessagingHosts`
- `~/.config/chromium/NativeMessagingHosts`
