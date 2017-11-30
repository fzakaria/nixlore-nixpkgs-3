From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Default to the new Amazon NTP service on our AMIs
Date: Thu, 30 Nov 2017 03:25:17 +0000
Message-ID: <32187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32187
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[As of today](http://docs.aws.amazon.com/AWSEC2/latest/UserGuide/set-time.html), AWS automatically provides NTP over the unroutable 169.254.169.123 address, so I think we should just default our NTP settings to point there for our AMIs.

@edolstra any objections?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32187
