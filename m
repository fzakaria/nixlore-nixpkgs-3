From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Systemd patch for multiline syslog messages, better output for exceptions of some modules
Date: Sun, 13 Oct 2013 16:47:36 +0000
Message-ID: <1072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1072
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need this patch to be applied to systemd: http://lists.freedesktop.org/archives/systemd-devel/2013-August/012475.html
We need this for multiline syslog messages to work, because now things like stacktraces produce many log messages and that's really not nice if you read logs in kibana for example ;)

I don't know if it's okay and if it will work to just update systemd or it's better to only add this patch?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1072
