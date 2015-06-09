From: "knupfer" <knupfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildlog is randomly interleaved when using multiple cores
Date: Tue, 09 Jun 2015 20:31:20 +0000
Message-ID: <8254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8254
X-GitHub-Login: knupfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it would be much more readable if the workers would print only the entire output of a package (or dependency). While being a bit more boring it would be much easier to understand the output (especially with many cores).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8254
