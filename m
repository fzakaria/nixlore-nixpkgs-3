From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perl: dependency on gcc and others
Date: Mon, 05 Oct 2015 19:38:55 +0000
Message-ID: <10244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10244
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does anyone know the use of `${perl}/lib/perl5/${version}/${system}-thread-multi/Config*`? There's various information gathered. Some make (or made) the build non-deterministic and some make it depend on gcc...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10244
