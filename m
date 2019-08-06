From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Doc: use authentic example for cherry-picking for stable
Date: Tue, 06 Aug 2019 14:51:51 +0000
Message-ID: <66207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66207
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current example is "nixos: Refactor the world."

I think such a change should in most cases not be backported. I think most of the time, backports are fixes or package updates which fixes problems.

Also use a reason in example that can in most cases just be copy and pasted, like:

"Reason: Fix needed in stable release too"

The current example says that, but in a funny or offensive manner:

"Reason: I just had a gut feeling that this would also be wanted by people from
the stone age."

This don't add any value here, might even confuse users and should probably not be accepted in a real PR.

https://nixos.org/nixpkgs/manual/#submitting-changes-stable-release-branches

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66207
