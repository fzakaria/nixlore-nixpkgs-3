From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Coq package questions
Date: Tue, 19 Apr 2016 16:46:54 +0000
Message-ID: <14829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14829
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @vbgl and others,

I have a couple of remarks on the Coq packages in the repositories.

Why is the default, coq-8.4pl6 ? Shouldn't the default be the last stable version coq-8.5pl1 ?

Is there any sense to keep a package pointing to the development version if this package needs to be updated by hand for each new commit? It hasn't been updated since 2014 by the way so nixpkgs.coq_8_5 is more advanced than nixpkgs.coq_HEAD.

Cheers,
Théo

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14829
