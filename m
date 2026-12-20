From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-filters: fix CVE-2025-64524
Date: Sun, 20 Dec 2026 16:39:50 +0000
Message-ID: <604367.c7890475528@nixpkgs.nixlore.dev>
In-Reply-To: <604367@nixpkgs.nixlore.dev>
References: <604367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604367#issuecomment-7890475528
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you can target this to the master branch, it's not a mass-rebuild

I've moved the fix on master instead of staging. When I did this, I haven't checked how many packages depended on it.
Thanks for the review!
