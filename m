From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nginx, postgresql: give corresponding groups permission to read
Date: Fri, 14 Sep 2018 18:58:24 +0000
Message-ID: <46670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46670
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The motivation here is that I'd like to add `datadog` user to `postgres` and `nginx` groups, which would allow datadog to read logs. I was actually the one that added exiting permissions to nginx back in 2013 and postgresql seems to date back to even svn in 2009.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46670
base-commit: 541b2413b48d9f91f98c3708de2f07441a71ef51
