From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.xserver.imwheel: Fix default extraOptions
Date: Fri, 20 Dec 2019 12:19:45 +0000
Message-ID: <76054.c567906497@nixpkgs.nixlore.dev>
In-Reply-To: <76054@nixpkgs.nixlore.dev>
References: <76054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76054#issuecomment-567906497
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm yeah I know what you mean. Maybe it doesn't matter here since I don't think imwheel has any options that could need escaping (as of now anyways), but I think we should strive for proper escaping by default.
