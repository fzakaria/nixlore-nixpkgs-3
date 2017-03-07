From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.phpfpm.phpOptions has no effect
Date: Tue, 07 Mar 2017 14:20:16 +0000
Message-ID: <23598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23598
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

setting something in this option (even syntax errors) has no effect on phpfpm
reverting ae67f060f28028c31b091460167bb598bd8d3e6d. solves the problem for me

### Steps to reproduce

on 17.03 write anything in services.phpfpm.phpOptions. And check the used php.ini in `systemctl status phpfpm-bla.service`

## Technical details

* System: 17.03.git.5b0c9d4

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23598
