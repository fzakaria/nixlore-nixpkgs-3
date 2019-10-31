From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Flask patch reversion causing breakage in development mode
Date: Thu, 31 Oct 2019 02:02:25 +0000
Message-ID: <72345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72345
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samdroid-apps

originally reported in https://github.com/NixOS/nixpkgs/issues/33093 (and or https://github.com/NixOS/nixpkgs/issues/42924) and worked on in https://github.com/NixOS/nixpkgs/pull/33094 , reverted in https://github.com/pallets/werkzeug/pull/1613

This is just my preliminary triage of an issue I ran into...details and/or repro to follow?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72345
