From: "RobertFischer" <RobertFischer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No man page for pg_dump
Date: Fri, 19 May 2017 19:08:34 +0000
Message-ID: <25928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25928
X-GitHub-Login: RobertFischer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I install the postgresql service, I don't have `man pg_dump`.

### Steps to reproduce
In your config:
`service.postgresql.enable = true`

Rebuild.

Verify that the `pg_dump` executable does exist.  (It should.)

From the shell, `man pg_dump` reports no man page found.

## Technical details

* Nix version: 17.03

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25928
