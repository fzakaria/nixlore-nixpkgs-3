From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: capitalize a bunch of service descriptions
Date: Sat, 09 Nov 2013 19:58:03 +0000
Message-ID: <1196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1196
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(systemd service descriptions that is, not service descriptions in "man
configuration.nix".)

Capitalizing each word in the description seems to be the accepted
standard.

Also shorten these descriptions:
- "Munin node, the agent process" => "Munin Node"
- "Planet Venus, an awesome ‘river of news’ feed reader" => "Planet Venus Feed Reader"

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1196
base-commit: 981c28735583f983ae25050fd1fc9533ae501aa0
