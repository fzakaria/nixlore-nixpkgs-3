From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pygtk build is broken
Date: Tue, 06 Dec 2016 13:19:38 +0000
Message-ID: <20943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20943
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

http://hydra.nixos.org/build/44579911 has the log of a failing build, which I can reproduce verbatim locally (so it would not appear to be transient).

This would appear to be a consequence of the big python infrastructure changes?  Maybe @FRidh (I'm guessing, and I apologize in advance if I'm guessing incorrectly)?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20943
