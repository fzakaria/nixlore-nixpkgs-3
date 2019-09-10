From: "SRGOM" <SRGOM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Feature request] Nightly tagging
Date: Tue, 10 Sep 2019 18:00:02 +0000
Message-ID: <68437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68437
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I wanted to suggest/request a feature- tagging nightly github revisions. 

This request is motivated by my encountering https://github.com/NixOS/nixpkgs/issues/65399 (and coming on here to find a `rev` before the bug came up. Such tagging would help users move quickly to a known-working version. (I know I know, local download + git bisect... is one pretty-good way to achieve this).

The tagging could look like this: `n2019.04.01`. To be clear, I'm not asking for any stability guarantees, nor does the name signify anything as such. If nightly is too frequent and creates the risk of overtagging leading to difficulty in finding other tags, perhaps consider a weekly or fortnightly tagging? (Tagging would be auto).

There is one downside, a user using this for pinning internet facing software puts himself at risk. But I think anybody using a nightly version would know the risks.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68437
