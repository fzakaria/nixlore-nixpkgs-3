From: "vielmetti" <vielmetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [tracking] aarch64 build on Packet Type 2A
Date: Mon, 13 Nov 2017 12:17:41 +0000
Message-ID: <31606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31606
X-GitHub-Login: vielmetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

A tracking issue to work on a release of NixOS to the Packet "Type 2A" Cavium ThunderX servers.

### Steps to reproduce

Log in to Packet, http://packet.net . Try to provision a Type 2A server with NixOS, notice that NixOS is missing as an operating system choice.

## Technical details

* System: Packet Type 2A https://www.packet.net/bare-metal/servers/type-2a/ (Cavium ThunderX dual socket 96-core ARMv8)

## See also

Packet Community Slack #worksonarm channel

The issue on the Packet Trello board is https://trello.com/c/Rv5YQb7T/127-support-nixos-on-armv8

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31606
