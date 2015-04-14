From: "auntieNeo" <auntieNeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Added piglit OpenGL test suite
Date: Tue, 14 Apr 2015 04:30:01 +0000
Message-ID: <7371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7371
X-GitHub-Login: auntieNeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added piglit, which is just a test suite for Mesa's OpenGL/OpenCL functionality. There's no real "release" version of piglit, just a git repository.

piglit uses waffle to do its cross platform OpenGL API initialization and window management.

Ran all of the quick tests on my netbook with the following command:
piglit run /nix/store/7k0xd1bdkwv5m2smf9hikbqg6s47amad-piglit-a04c0af968922b694221899d6da5f5a752a304f8/lib/piglit/tests/quick.py /tmp/piglit_results

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7371
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
