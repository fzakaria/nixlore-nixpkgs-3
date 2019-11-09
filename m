From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gnome nixpkgs documention doesn't explain manual wrapping
Date: Sat, 09 Nov 2019 04:32:16 +0000
Message-ID: <73091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73091
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
People would like to know clearly how to wrap manually using wrapGAppsHook.

It would need to simply explain to use `dontWrapGApps = true` and to use `wrapGApp`.
We sort of explain this in the FAQ section, but it could be better if this was in the main content.

Qt documentation has a similar explanation 
* https://nixos.org/nixpkgs/manual/#sec-language-qt
> Set dontWrapQtApps to stop applications from being wrapped automatically. It is required to wrap applications manually with wrapQtApp, using the syntax of wrapProgram executable makeWrapperArgs : 

And a code example.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73091
