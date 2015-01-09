From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: coreutils fails to build with assertion failures in check phase
Date: Fri, 09 Jan 2015 02:03:20 +0000
Message-ID: <5652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5652
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to update from 84d6debf46a22cf08710e094dce0bfc652f729d3 to 388848fa9f188f25286b62e013609df337174c5c (both completed with green check marks in the `nixos:trunk-combined:tested` hydra job), I'm not being able to build coreutils.

Here is the complete log file (search for `FAIL:`): https://gist.github.com/wizeman/bbef3cec1f8917fbd600

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5652
