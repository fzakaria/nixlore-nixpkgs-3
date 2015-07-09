From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [WIP] Make GCC 5.x the default
Date: Thu, 09 Jul 2015 22:26:53 +0000
Message-ID: <8729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8729
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the changes in staging / master, we should be able to start isolating the remaining problems breaking adoption of gcc5. I already maintain my own branch which has defaulted to gcc5 for a while so a lot of major kinks have already been worked out. Please test the changes in staging.post-15.06 if you would like to help the effort of getting nixpkgs ready for gcc5. The migration should be easiest if we mainline transition patches into master / staging where appropriate, as they have been entirely backward compatible with the old compiler. Merging the patches into mainline should reduce the effort of keeping a separate branch, as the branch is just the switch to gcc5.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8729
