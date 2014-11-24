From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: $CC gone since merge of 'staging'?
Date: Mon, 24 Nov 2014 21:32:07 +0000
Message-ID: <5117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5117
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example breakage, 'sloccount':

http://hydra.nixos.org/build/16931642

The 'sloccount' expression substitutes 'gcc' with '$CC', which is empty. Didn't I see someone say something about $CC recently? Was it you, @edolstra?

Should this be fixed by adding $CC to stdenv or stop expressions depending on $CC?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5117
