From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Never put `buildInputs` and `propagatedBuildInputs` on the PATH
Date: Wed, 16 Aug 2017 22:38:28 +0000
Message-ID: <28325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28325
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll soon fix https://github.com/NixOS/nixpkgs/issues/21191: ensuring they aren't are on the PATH when cross compiling. But it would be more consistent do do that regardless of whether we're cross compiling, so that cross builds are less likely to fail assuming the native ones get more testing.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28325
