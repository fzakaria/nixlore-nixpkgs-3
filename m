From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: EC2 instances fail to start up with no SSH key
Date: Thu, 20 Apr 2017 01:00:48 +0000
Message-ID: <25048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25048
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For various reasons, I need to spin up an EC2 instance with no configured SSH key, and the current `get-ec2-data` thingy barfs in that situation.

cc @edolstra @rbvermaa

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25048
