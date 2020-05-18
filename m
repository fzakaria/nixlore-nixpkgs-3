From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Android Studio needs a new maintainer
Date: Mon, 18 May 2020 15:21:33 +0000
Message-ID: <88071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88071
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I don't use Android Studio anymore so it would be good to have a new maintainer. The Nix expression is unfortunately a bit complex but updates are usually really simple / trivial
(i.e. only `version`, `build`, and `sha256Hash` need to be updated in `pkgs/applications/editors/android-studio/default.nix`).
Would be great if the new maintainer could also test the emulator (my current test setup is unfortunately not compatible).

Update notifications can be obtained via the following feed:
https://androidstudio.googleblog.com/feeds/posts/default

I'm happy to help out if there are any questions/problems ;)
I could also review (code only as the update should already be tested) and merge the PRs in a timely manner if that would help.

Currently we track all three channels (`stable`, `beta`, and `dev`/`canary`) but this could be reduced to `stable` only (in which case we'd mark the other channels as broken so that users that depend on them could step up and start maintaining them).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/88071
