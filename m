From: "robinp" <robinp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chromium versions that match `puppeteer` release versions.
Date: Tue, 15 Oct 2019 11:45:30 +0000
Message-ID: <71179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71179
X-GitHub-Login: robinp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Puppeteer (https://github.com/GoogleChrome/puppeteer) is a nodejs package that lets you control (headless) Chromium/Chrome instances. It is the state of the art to do so.

[As stated](https://github.com/GoogleChrome/puppeteer#q-why-doesnt-puppeteer-vxxx-work-with-chromium-vyyy), a given puppeteer version should go along with a specific Chromium version. The versions can be found on the Puppeteer release page (https://github.com/GoogleChrome/puppeteer/releases)

While one can package `puppeteer`, or more specifically `puppeteer-core` (latter doesn't try to automatically download the right Chromium version, which wouldn't work as-is on NixOS anyway) using `node2nix`, but the Chromium already packaged in nixpkgs is of course a different version.

At the most basic, would be nice to supply chromium derivations for the versions listed on above release page. As a bonus step, puppeteer could be packaged, pointing to those versions.

Thank you!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71179
