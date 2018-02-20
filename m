From: "MasseGuillaume" <MasseGuillaume@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature request: Bump monodevelop to 7.3.3.17
Date: Tue, 20 Feb 2018 07:02:00 +0000
Message-ID: <35211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35211
X-GitHub-Login: MasseGuillaume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On master monodevelop is at 5.9.4.5. This is a rather old version. For example, this prevented me to install `Microsoft.CodeAnalysis` since the nuget version is too old.

I spent ~4h trying to bump to 7.3.3.17. Here is what I got so far:
https://github.com/MasseGuillaume/nixpkgs/commit/55dcf0be6bef433600770de9c9cbc0c1b0c2e18f

One major change is the switch to msbuild since it's now open source.

To build msbuild you will need to have dotnet: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/coreclr/default.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35211
