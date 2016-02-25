From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] chromium{,Beta,Dev}: 48.0.2564.97 -> 48.0.2564.116 (release-15.09)
Date: Thu, 25 Feb 2016 18:53:23 +0000
Message-ID: <13457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13457
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re: https://github.com/NixOS/nixpkgs/pull/13455

From the debian security mailing list:

Several vulnerabilities have been discovered in the chromium web browser.

CVE-2016-1622

```
It was discovered that a maliciously crafted extension could bypass
the Same Origin Policy.
```

CVE-2016-1623

```
Mariusz Mlynski discovered a way to bypass the Same Origin Policy.
```

CVE-2016-1624

```
lukezli discovered a buffer overflow issue in the Brotli library.
```

CVE-2016-1625

```
Jann Horn discovered a way to cause the Chrome Instant feature to
navigate to unintended destinations.
```

CVE-2016-1626

```
An out-of-bounds read issue was discovered in the openjpeg library.
```

CVE-2016-1627

```
It was discovered that the Developer Tools did not validate URLs.
```

CVE-2016-1628

```
An out-of-bounds read issue was discovered in the pdfium library.
```

CVE-2016-1629

```
A way to bypass the Same Origin Policy was discovered in Blink/WebKit,
along with a way to escape the chromium sandbox.
```

(cherry picked from commit 712d59225e52c7636e315cb2cce35e357114b183)
###### Things done:
- [ ] Tested via `nix.useChroot`.
- [ ] Built on platform(s): .
- [ ] Tested compilation of all pkgs that depend on this change.
- [ ] Tested execution of binary products.
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13457
base-commit: d8aae2964d387eb98ff016fd7696729331f1b2e9
