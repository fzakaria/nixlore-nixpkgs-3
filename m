From: "moretea" <moretea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Automatically open ports for matrix synapse server
Date: Tue, 31 Jan 2017 22:44:47 +0000
Message-ID: <22328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22328
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a `openPortsInFirewall` option, with a default of `true`. It's pretty pointless to run a matrix server without connecting to other ones.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22328
