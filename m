From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/network-interfaces: Add sit interfaces
Date: Thu, 26 Jun 2014 05:27:26 +0000
Message-ID: <3087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3087
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, we had no method for creating 6-to-4 tunneled interfaces.
This patch adds the option networking.sits, which allows the user to
create named 6-to-4 sit devices.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3087
base-commit: 8e99197c9982375f624c9e472c338620c74ddac4
