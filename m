From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Fix Graylog on NixOS 16.09
Date: Fri, 17 Feb 2017 20:43:53 +0000
Message-ID: <22917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22917
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears Graylog doesn't actually work on NixOS 16.09 due to Elasticsearch begin at version 2.4.x and Graylog requiring version 2.3.x. See https://github.com/Graylog2/graylog2-server/issues/2763#issuecomment-246293031 for reference. I get the exact same issue as described in that issue.

This PR cherry-picks Graylog in NixOS 16.09 to be the same version as in current master. I am currently running it without issues on 16.09.

Maintainer CC: @fadenb

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22917
base-commit: 33ed68f8764bc99b5fe89d85ab685e87d35380cd
