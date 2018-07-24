From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: audit.log rotation
Date: Tue, 24 Jul 2018 17:40:35 +0000
Message-ID: <44059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44059
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
It seems that the NixOS module doesn't export an option to configure rotation of  `/var/log/audit/audit.log` in order to avoid server crashes due to out of disk space errors (or to use something different than the default (which on Red Hat apparently is 6MB)). Is that correct? 
## Technical details

Any NixOS version

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44059
