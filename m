From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Font looks different + really bad kerning
Date: Fri, 15 Jul 2016 08:49:28 +0000
Message-ID: <16978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16978
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Somewhere between b5a95b1 and 6af0f57f91f5b87e10186f7d26a345cab565478c there is a commit that changes the default fonts on NixOS. Most text is just _different_ (I'd say, a bit less readable). But some text in the terminal (gnome-terminal) is completely borked (in regards to positioning):

![selection_002](https://cloud.githubusercontent.com/assets/133602/16868593/c71b8420-4a78-11e6-8346-b84243b8c9b9.png)

Look at how the 's' is drawn on top of the 'M'. And generally the positioning of glyphs is... not right!
### Steps to reproduce

Compare how fonts look in a few apps on nixpkgs b5a95b1 vs 6af0f57f91f5b87e10186f7d26a345cab565478c.
## Technical details
- System: x86_64-linux NixOS at master branch (6af0f57f91f5b87e10186f7d26a345cab565478c). No fonts.\* settings in my configuration.nix file (never had that). GNOME3 desktop and gnome-terminal.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16978
