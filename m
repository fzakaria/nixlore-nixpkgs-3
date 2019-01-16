From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Install gsettings schemas
Date: Wed, 16 Jan 2019 19:08:30 +0000
Message-ID: <54083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54083
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Provide global access to gsettings schemas of installed packages.

resolves https://github.com/NixOS/nixpkgs/issues/19590
resolves  https://github.com/NixOS/nixpkgs/issues/54082

Will also help with various plugins that's picked up from the global environment, but which doesn't expose its own gsettings schemas properly (eg. https://github.com/NixOS/nixpkgs/issues/42176)

###### Things done

Running with this on my machine right now.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/54083
base-commit: cddd36e48a72f3b339405af03743222a828165db
