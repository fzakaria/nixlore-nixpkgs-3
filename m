From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: newlines broken in docker interactive output
Date: Thu, 13 Jul 2017 17:05:30 +0000
Message-ID: <27360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27360
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
See https://github.com/moby/moby/issues/33101

After the docker 17.06ce update, console output from interactive containers doesn't correctly reset the cursor to the start of lines after a linefeed.

It looks like there is a fix for this in https://github.com/moby/moby/pull/33128 if someone can figure out how to apply it.

## Technical details

* System: 17.09.git.47868cb (Hummingbird)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27360
