From: "bflyblue" <bflyblue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: datadog 5: fails to parse newer iostat output
Date: Thu, 24 May 2018 14:40:56 +0000
Message-ID: <40103.c391739809@nixpkgs.nixlore.dev>
In-Reply-To: <40103@nixpkgs.nixlore.dev>
References: <40103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40103#issuecomment-391739809
X-GitHub-Login: bflyblue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I did a little poking around to investigate this issue it seemed like the version of the agent in Nix was a bit dated anyway, so my personal preference would be to use a newer version. Upstream patched their code 9 days ago according to the issue I linked to above.
