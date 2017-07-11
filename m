From: "Hinidu" <Hinidu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unity3D: build or package games fpr NixOS
Date: Tue, 11 Jul 2017 12:08:26 +0000
Message-ID: <27300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27300
X-GitHub-Login: Hinidu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello!
I'm trying to run a game on NixOS built with Unity3D on Windows and I can't because it assumes FHS-compliant paths to linter and dynamic libraries. And the same is still the true when I build the game using Unity3D installed on NixOS.
I found some information about patchelf and buildFHSUserEnv but I have not enough experience to find out what exactly I should do. My experiments with patchelf and ldd have been failed :cry:
Maybe we can add some helper to nixpkgs or provide some information in documentation about this topic?
Thank you in advance!

PS: I'm not sure whether it is the right place to ask but I didn't get any response on irc channel.
ping @jb55 @abbradar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27300
