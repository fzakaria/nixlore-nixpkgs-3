From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Expose the gns proxy service as a configuration option
Date: Mon, 01 Jul 2019 01:37:51 +0000
Message-ID: <63971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63971
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Right now there is an option to start gnunet service, but there's no option to start `/lib/gnunet/libexec/gnunet-gns-proxy`. It's an useful service to have, and it seems it could be used to anonymize normal DNS requests as well. Something to explore, and from all could benefit.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63971
