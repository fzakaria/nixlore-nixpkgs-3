From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Xml catalogs
Date: Mon, 16 Jul 2012 07:30:53 +0000
Message-ID: <51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have expressions that contain xml catalogs register setupHooks that insert them into the XML_CATALOG_FILES environment variable. Then we can set them as dependencies to expressions that use them (like asciidoc).

And add the new asciidoc version,.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51
base-commit: 039b70904193091cc894e47491010343f5cefebb
