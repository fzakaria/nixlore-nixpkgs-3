From: "darklajid" <darklajid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixpkgs: Bump screen to 4.2.1
Date: Thu, 08 May 2014 13:20:17 +0000
Message-ID: <2573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2573
X-GitHub-Login: darklajid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine locally.

Dropped both patches, because

1) Arch Linux (the source of these according to the first line in both) dropped them as well

2) The caption colors patch was applied upstream (see [1])

3) The terminal name length was solved with a single constant upstream (instead of patching two places)

1: http://git.savannah.gnu.org/cgit/screen.git/tree/src/screen.c#n2238

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2573
base-commit: 709ccd520bd3c9277ce97eb0dc96d06bae4deae3
