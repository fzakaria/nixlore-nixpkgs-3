From: "anderslundstedt" <anderslundstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PyWebDAV's davserver binary not working
Date: Tue, 15 Oct 2019 21:52:09 +0000
Message-ID: <71209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71209
X-GitHub-Login: anderslundstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The binary `davserver` from the package `python2Packages.PyWebDAV` does not work on 19.09 nor does it work on unstable. It worked on 19.03. Running `davserver` after installing the package gives

    pywebdav.lib package not found! Please install into site-packages or set PYTHONPATH!

**To Reproduce**
Steps to reproduce the behavior:
1. Be on 19.09 or unstable.
2. Install `python2Packages.PyWebDAV`.
3. Run `davserver`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71209
