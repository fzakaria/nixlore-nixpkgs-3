From: "ilikeavocadoes" <ilikeavocadoes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] WIP: nixos: update system.stateVersion disclaimer
Date: Mon, 25 Nov 2019 11:36:25 +0000
Message-ID: <74138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74138
X-GitHub-Login: ilikeavocadoes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change
A year ago I asked on discourse if I should ever want to change my system.stateVersion (https://discourse.nixos.org/t/when-should-i-change-system-stateversion/1433). I got my answer, but I thought the comment on the default configuration.nix is a bit misleading. It's meant to tell the user that the user doesn't need to change this value ever, but instead left me to wonder if it should regularly be changed.

Many new users seem to have this exact confusion. By a quick search I found at least 4 threads on discourse where someone asks the same question. I also periodically get hearts on discourse to my last message in the thread, where I state that I understand now that I should never change system.stateVersion. The thread also has more than 1 200 views, which is way more than a simple question should get. I think this is an indication that many users search for an answer to this same question.

I propose that the message to be reworded, but am unsure about the best wording. My current change is just an example, which I intend to replace with a better text. Any ideas about a better message?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/74138
base-commit: 0f3cf4234da84d486d7ca8d1f4a2ce0db0da520b
