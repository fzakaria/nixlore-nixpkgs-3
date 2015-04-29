From: "jtbuchanan" <jtbuchanan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.rsyslogd.enable = true causes rebuild to fail (hvm instances)
Date: Wed, 29 Apr 2015 19:32:57 +0000
Message-ID: <7634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7634
X-GitHub-Login: jtbuchanan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, 
Adding services.rsyslogd.enable = true;   to a NixOS configuration file and attempting an nixos-rebuild switch causes a failure with the syslog.service 

There may be something wrong with the nixos.pkgs.rsyslog package?

Thank you

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7634
