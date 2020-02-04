From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dbus-daemon expects a user "pulse", but it does not exist
Date: Tue, 04 Feb 2020 12:30:03 +0000
Message-ID: <79220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79220
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My system is running a current version of NixOS unstable. Now, I find plenty of these messages in my system's log:

    dbus-daemon[1239]: Unknown username "pulse" in message bus configuration file

Is it possible that the generated dbus-daemon configuration is incorrect?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79220
