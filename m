From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scons: 2.5.1 -> 3.0.0
Date: Fri, 20 Oct 2017 14:39:26 +0000
Message-ID: <30580.c338225808@nixpkgs.nixlore.dev>
In-Reply-To: <30580@nixpkgs.nixlore.dev>
References: <30580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30580#issuecomment-338225808
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upgrade shouldn't cause any build failures, but due to some unrelated failures and packages that were broken before the upgrade (10 packages in my case - I was a bit behind master) I couldn't verify everything.

But IMO this shouldn't cause any regressions.
