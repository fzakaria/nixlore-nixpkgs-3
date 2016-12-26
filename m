From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages.protobuf missing C extension
Date: Mon, 26 Dec 2016 21:49:38 +0000
Message-ID: <21432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21432
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `pythonPackages.protobuf` is missing the `_message.so` file. It gets built during the check phase, but never gets copied into the store path.

/cc @wkennington

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21432
