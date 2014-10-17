From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Xfce mixer applet does not work
Date: Fri, 17 Oct 2014 00:57:21 +0000
Message-ID: <4563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4563
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happens because of unset GST_PLUGIN_SYSTEM_PATH variable in xfce4-panel environment. I would be happy to fix it, however just wrapping xfce4-panel seems too "hard-coded" for me. How do we solve "wrapper for a library" problem usually?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4563
