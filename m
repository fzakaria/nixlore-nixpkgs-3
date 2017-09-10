From: "shosti" <shosti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pam_u2f: also require first factor?
Date: Sun, 10 Sep 2017 06:25:01 +0000
Message-ID: <29172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29172
X-GitHub-Login: shosti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pam_u2f is currently always configured as being "sufficient", so no password is necessary if U2F authentication succeeds. It would be nice if it were optionally "requisite" instead (similarly to https://github.com/NixOS/nixpkgs/pull/22724 for OATH), since U2F is designed for second-factor auth after all.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29172
