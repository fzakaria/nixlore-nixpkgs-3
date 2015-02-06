From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: We have several ruby_2_1_* minor versions for no apparent reason
Date: Fri, 06 Feb 2015 00:32:30 +0000
Message-ID: <6188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6188
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not too tuned into how the ruby ecosystem works in nix, but it strikes me as unusual to have that many minor revisions of the same program.

As of right now, we have these:
- ruby_1_8_7
- ruby_1_9_3
- ruby_2_0_0
- ruby_2_1_0
- ruby_2_1_1
- ruby_2_1_2
- ruby_2_1_3
- ruby_2_2_0

Do we really want to keep them all around? I need to patch some for some darwin work and it's kind of annoying to have to go change all of them in the same way. If we do need all those versions, perhaps we can factor out the common behavior?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6188
