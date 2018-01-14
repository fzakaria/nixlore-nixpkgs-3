From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] elasticsearch-curator-5.4.1 on release-17.09
Date: Sun, 14 Jan 2018 15:19:29 +0000
Message-ID: <33760.c357518728@nixpkgs.nixlore.dev>
In-Reply-To: <33760@nixpkgs.nixlore.dev>
References: <33760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33760#issuecomment-357518728
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, not yet. Implicit `name` attribute was added after branching off (https://github.com/NixOS/nixpkgs/pull/31173). That means, either `name` should be added again, or we should backport 78ed9da5e4d9c4cd3451d10195f816eb0c0983d8. We should go for the latter as it is harmless.
