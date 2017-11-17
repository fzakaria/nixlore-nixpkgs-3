From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Why is the ".version" file in master set to "18.03"?
Date: Fri, 17 Nov 2017 22:22:00 +0000
Message-ID: <31779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31779
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a file called `.version` in the root of this repository. I can't find any documentation about what it's for, but it seems to affect the manual, because its contents are "18.03" and when I build the manual its title is "Version 18.03pre-git". So, two things:

1. Can we write down somewhere what the purpose of the `.version` file is?
2. I think it's wrong?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31779
