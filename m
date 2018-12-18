From: "memberbetty" <memberbetty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aws-google-auth: U2F login unavailable
Date: Tue, 18 Dec 2018 11:15:09 +0000
Message-ID: <52471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52471
X-GitHub-Login: memberbetty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Even after #52445 is merged, 
starting aws-google-auth still returns:

> Failed to import U2F libraries, U2F login unavailable. Other methods can still continue.

### Steps to reproduce

`aws-google-auth`

## Technical details
Applies to a future version of `master` on NixOS.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52471
