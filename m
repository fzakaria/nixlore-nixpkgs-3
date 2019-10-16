From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcv-rack: Fix broken glfw fork issue
Date: Wed, 16 Oct 2019 21:02:57 +0000
Message-ID: <71233.c542890606@nixpkgs.nixlore.dev>
In-Reply-To: <71233@nixpkgs.nixlore.dev>
References: <71233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71233#issuecomment-542890606
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it doesn't work because the `fetchFromGitHub { fetchSubmodules = true; }` tries to fetch the same missing commit.
