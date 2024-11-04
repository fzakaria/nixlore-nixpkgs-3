From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inconsistent handling of JAVA_HOME across our various java expressions
Date: Mon, 04 Nov 2024 04:04:01 +0000
Message-ID: <23557.c2453788185@nixpkgs.nixlore.dev>
In-Reply-To: <23557@nixpkgs.nixlore.dev>
References: <23557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23557#issuecomment-2453788185
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would be a good thing to standardize. In the majority of cases, you'd want the setup hook pulled as part of a devshell or builder because that's generally how applications attempt to find the java binaries.
