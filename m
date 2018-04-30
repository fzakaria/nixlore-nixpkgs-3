From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] format xml nixpkgs documentation
Date: Mon, 30 Apr 2018 02:32:46 +0000
Message-ID: <39700.patch.a07d0a0a5af4@nixpkgs.nixlore.dev>
In-Reply-To: <39700@nixpkgs.nixlore.dev>
References: <39700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39700/commits/a07d0a0a5af4cbe48676e89bc87334d24ea52bbc
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/coding-conventions.xml           | 1214 ++++----
 doc/configuration.xml                |  569 ++--
 doc/contributing.xml                 |   38 +-
 doc/cross-compilation.xml            |  689 +++--
 doc/functions.xml                    | 1110 +++----
 doc/languages-frameworks/beam.xml    |  500 ++--
 doc/languages-frameworks/bower.xml   |  289 +-
 doc/languages-frameworks/coq.xml     |   60 +-
 doc/languages-frameworks/go.xml      |  174 +-
 doc/languages-frameworks/index.xml   |   59 +-
 doc/languages-frameworks/java.xml    |   84 +-
 doc/languages-frameworks/lua.xml     |   43 +-
 doc/languages-frameworks/perl.xml    |  233 +-
 doc/languages-frameworks/qt.xml      |  108 +-
 doc/languages-frameworks/ruby.xml    |   92 +-
 doc/languages-frameworks/texlive.xml |  108 +-
 doc/manual.xml                       |   47 +-
 doc/meta.xml                         |  544 ++--
 doc/multiple-output.xml              |  382 ++-
 doc/overlays.xml                     |  256 +-
 doc/package-notes.xml                |  927 +++---
 doc/platform-notes.xml               |   84 +-
 doc/quick-start.xml                  |  372 ++-
 doc/release-notes.xml                | 1353 +++++----
 doc/reviewing-contributions.xml      |  739 +++--
 doc/stdenv.xml                       | 4149 ++++++++++++++------------
 doc/submitting-changes.xml           |  860 +++---
 27 files changed, 8263 insertions(+), 6820 deletions(-)

[nixlore: this patch is 655805 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/doc/coding-conventions.xml b/doc/coding-conventions.xml
diff --git a/doc/configuration.xml b/doc/configuration.xml
diff --git a/doc/contributing.xml b/doc/contributing.xml
diff --git a/doc/cross-compilation.xml b/doc/cross-compilation.xml
diff --git a/doc/functions.xml b/doc/functions.xml
diff --git a/doc/languages-frameworks/beam.xml b/doc/languages-frameworks/beam.xml
diff --git a/doc/languages-frameworks/bower.xml b/doc/languages-frameworks/bower.xml
diff --git a/doc/languages-frameworks/coq.xml b/doc/languages-frameworks/coq.xml
diff --git a/doc/languages-frameworks/go.xml b/doc/languages-frameworks/go.xml
diff --git a/doc/languages-frameworks/index.xml b/doc/languages-frameworks/index.xml
diff --git a/doc/languages-frameworks/java.xml b/doc/languages-frameworks/java.xml
diff --git a/doc/languages-frameworks/lua.xml b/doc/languages-frameworks/lua.xml
diff --git a/doc/languages-frameworks/perl.xml b/doc/languages-frameworks/perl.xml
diff --git a/doc/languages-frameworks/qt.xml b/doc/languages-frameworks/qt.xml
diff --git a/doc/languages-frameworks/ruby.xml b/doc/languages-frameworks/ruby.xml
diff --git a/doc/languages-frameworks/texlive.xml b/doc/languages-frameworks/texlive.xml
diff --git a/doc/manual.xml b/doc/manual.xml
diff --git a/doc/meta.xml b/doc/meta.xml
diff --git a/doc/multiple-output.xml b/doc/multiple-output.xml
diff --git a/doc/overlays.xml b/doc/overlays.xml
diff --git a/doc/package-notes.xml b/doc/package-notes.xml
diff --git a/doc/platform-notes.xml b/doc/platform-notes.xml
diff --git a/doc/quick-start.xml b/doc/quick-start.xml
diff --git a/doc/release-notes.xml b/doc/release-notes.xml
diff --git a/doc/reviewing-contributions.xml b/doc/reviewing-contributions.xml
diff --git a/doc/stdenv.xml b/doc/stdenv.xml
diff --git a/doc/submitting-changes.xml b/doc/submitting-changes.xml

The whole patch: https://github.com/NixOS/nixpkgs/commit/a07d0a0a5af4cbe48676e89bc87334d24ea52bbc.patch
