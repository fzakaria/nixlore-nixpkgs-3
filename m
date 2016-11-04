From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cjdns needs grsec permissions added
Date: Fri, 04 Nov 2016 05:19:05 +0000
Message-ID: <20146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20146
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
grsec stops cjdns from working  without 'setcap "cap_net_admin+eip cap_net_raw+eip" cjdroute".

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20146
