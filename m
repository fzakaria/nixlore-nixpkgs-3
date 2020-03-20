From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Why do we have the release tagging policy that we do?
Date: Fri, 20 Mar 2020 20:07:03 +0000
Message-ID: <83024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83024
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pardon me for the stupid question. I recall that back in the day we created tags for upcoming releases like `18.09-beta`, which tagged the commit from which the release branch was branched off. However, something didn't work the way we expected with those tags, so we changed the policy to tag the first commit of the newly created branch, e.g. `18.09-beta` was effectively created on the `master` but the subsequent release tags were not. I recall that there was some reason, but I don't recall what the reason was! 

Can someone please enlighten me?

Ping @vcunat, who probably knows.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83024
