From: "inanna-malick" <inanna-malick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add tips for resolving https issues in containers
Date: Thu, 26 Jan 2017 23:15:49 +0000
Message-ID: <22183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22183
X-GitHub-Login: inanna-malick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into some issues making HTTPS requests from a container built with `buildImage`. I've added notes with tips for resolving similar issues.

###### Motivation for this change

Reduce frustration for new users of `buildImage` by providing advice for fixing common errors

###### Things done

I'm not sure what steps I should take for a documentation-only change, please let me know if I can add/do anything to improve this PR.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22183
base-commit: 2f367e0af714bb6e7abcd3b79d7bd31bd946a3d3
