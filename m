From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Add more configurable options to mumble
Date: Fri, 31 Jan 2014 04:42:45 +0000
Message-ID: <1638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1638
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This set of patches adds more configurable options to mumble and murmur. Speechd is now optional and disabled by default as per #1606 and #1287. ICE is now available and built by default for murmur. Some other miscellaneous changes are made as well.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1638
base-commit: 01ac8601009aa07b25405b0991485c69955eca86
