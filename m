From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add /usr/include to buildFHSEnv?
Date: Fri, 02 Oct 2015 16:03:53 +0000
Message-ID: <10184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10184
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today I tried to use Yocto/OpenEmbedded in a buildFHSUserEnv (which builds on top of buildFHSEnv). I found that it fails because /usr/include does not exist.

With the "extraBuildCommands" hook, I was able to create /usr/include locally, but shouldn't buildFHSEnv do this by itself?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10184
