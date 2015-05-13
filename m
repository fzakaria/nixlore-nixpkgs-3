From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: undefined reference to `gnutls_protocol_set_priority'
Date: Wed, 13 May 2015 17:03:00 +0000
Message-ID: <7833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7833
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Several important builds fail with that error, i.e.:
- git-annex: http://hydra.cryp.to/build/838505
- gwenhywfar-4.10.0beta: http://hydra.cryp.to/build/835742/nixlog/9/raw

Does anyone know what caused this linker error?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7833
