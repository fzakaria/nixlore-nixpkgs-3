From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] doc: Disable wrapping source
Date: Fri, 06 Sep 2019 02:33:52 +0000
Message-ID: <68181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68181
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even a simple typo fix can result in a reflow of a whole paragraph, leading to illegible diffs. The majority of text editors supports wrapping the source code to a comfortable width so it makes sense to me to sacrifice the few that do not rather than the unfortunately line-oriented diff tools.

For GitHub, you can install https://github.com/StylishThemes/GitHub-code-wrap.

cc @samueldr @grahamc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68181
base-commit: cde50a4fab169a90ee4a6c08e82c77be803aa744
