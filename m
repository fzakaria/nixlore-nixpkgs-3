From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kbd: 2.0.3 -> 2.0.4
Date: Fri, 28 Jul 2017 17:03:43 +0000
Message-ID: <27304.c318708810@nixpkgs.nixlore.dev>
In-Reply-To: <27304@nixpkgs.nixlore.dev>
References: <27304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27304#issuecomment-318708810
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's weird. What kind of test is this? The `unicode_start` and `unicode_stop` scripts never worked before. Is this problem from the `substituteInPlace` command, or an error when running the scripts?
