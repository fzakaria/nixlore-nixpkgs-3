From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backblaze-b2: 4.7.1 -> 5.0.4
Date: Sun, 20 Dec 2026 20:45:27 +0000
Message-ID: <605180.c7894235714@nixpkgs.nixlore.dev>
In-Reply-To: <605180@nixpkgs.nixlore.dev>
References: <605180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605180#issuecomment-7894235714
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for pointing that out, @FliegendeWurst . Looks like staging-next has a more strict check on Python packages, so `pname` has to match pyproject.toml. It never matched for this package, but now I updated it to match. Builds on staging-next now!
