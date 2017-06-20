From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sane config dir saved in environment variable, requiring logout/login on switch
Date: Tue, 20 Jun 2017 14:57:59 +0000
Message-ID: <26727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26727
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module sets `$SANE_CONFIG_DIR`, so at a switch the configuration dir is not changed.
Is there a special reason we don’t use `environment.etc`, @abbradar?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26727
