From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Generalize EC2 metadata gathering in NixOS
Date: Tue, 24 Jan 2017 18:32:15 +0000
Message-ID: <22105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22105
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Google Cloud supports something similar, as does packet.net. We could allow them all to configure themselves automatically at startup if we didn't hardcode the 169.254.169.254 URL and instead made it configurable.

cc @rbvermaa @grahamc @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22105
