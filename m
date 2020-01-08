From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/types: Allow paths as submodule values
Date: Wed, 08 Jan 2020 23:06:27 +0000
Message-ID: <76861.c572301087@nixpkgs.nixlore.dev>
In-Reply-To: <76861@nixpkgs.nixlore.dev>
References: <76861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76861#issuecomment-572301087
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed the `allowsPathsAsValues` again, fixed the `either` in certmgr, backported the `path.check` fix and added a release note for the incompatibility.
