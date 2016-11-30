From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aws-sdk-cpp no longer builds
Date: Wed, 30 Nov 2016 13:52:46 +0000
Message-ID: <20817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20817
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
This seems to be keeping the unstable channels from updating:
http://hydra.nixos.org/build/44207135/log/raw

It seems to talk about Darwin despite `platforms` being set to only be Linux. I am not sure that is relevant.

@edolstra updated `aws-sdk-cpp` in b60873ed99ccdcd4c0fadc452ba025a75176dc16

The change builds fine for me locally but Hydra seems unhappy with it.

Could you take a look at this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20817
