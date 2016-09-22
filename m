From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Put fonts into their own namespace
Date: Thu, 22 Sep 2016 21:46:47 +0000
Message-ID: <18855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18855
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the discussion on #18775 we touched on the possibility of putting fonts into their own set - for example, the top-level package `inconsolata` instead becomes `fonts.inconsolata`. I think it would make it easier to search for fonts, and might be nice to clean up the top-level namespace a little (we have a lot of font packages, and there are plenty more out there that could be added - I wouldn't be surprised if some names conflict with software names).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18855
