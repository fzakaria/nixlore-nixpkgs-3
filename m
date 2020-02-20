From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lumo 1.10.1: fix missing dependency
Date: Thu, 20 Feb 2020 23:24:43 +0000
Message-ID: <80655.c589406407@nixpkgs.nixlore.dev>
In-Reply-To: <80655@nixpkgs.nixlore.dev>
References: <80655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80655#issuecomment-589406407
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hlolli You can do an interactive rebase and squash that cleanup commit into the first, and make sure the first commit has the  

```
(cherry picked from commit ef712ff)
(cherry picked from commit ad56672)
```
 in the body.
