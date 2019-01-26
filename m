From: "memberbetty" <memberbetty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Zoneminder auto-upgrades are not supported
Date: Sat, 26 Jan 2019 16:29:27 +0000
Message-ID: <54630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54630
X-GitHub-Login: memberbetty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
https://github.com/NixOS/nixpkgs/pull/53495 added Zoneminder, but it seems there is no code that handles upgrades, while that is provided by upstream and for example the Ubuntu packaging.

It seems to be more of a developer preview version on NixOS than something that could be used by end-users in a production environment. I would have added a flag like `service.zoneminder.i_am_a_developer_and_know_this_breaks_on_upgrades` that needs to be set to true before it does something for that reason.   
 
I welcome the progress that has been made, but it doesn't appear to be in good enough shape to compete with other solutions. 

I will open another issue for adding declarative camera support (https://github.com/NixOS/nixpkgs/issues/54631), because there was another user who also wanted to have that, which should also make this issue smaller.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54630
