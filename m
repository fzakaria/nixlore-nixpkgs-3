From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixpkgs docs: Use SVGs for callouts
Date: Mon, 26 Mar 2018 18:07:59 +0000
Message-ID: <37881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37881
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace the `gif` callout images with SVGs for higher quality rendering. Also works in the epub.

Note the now/before also shows some style / color changes to the text. These are _NOT_ being changed, the docs build with one style and are changed when they deploy to nixos.org.

I'll backport this too.

Now:

![](https://screenshotscdn.firefoxusercontent.com/images/dec76eb2-1eb4-409f-94b3-69204f59dc80.png)

Before:

![](https://screenshotscdn.firefoxusercontent.com/images/4f218493-cd7c-4063-afb8-020ad6056cc7.png)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/37881
base-commit: 47205202e3e7b6699c2c085bbd9d11d73c598d68
