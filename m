From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcre: patch CVE-2016-1283
Date: Fri, 08 Apr 2016 23:28:43 +0000
Message-ID: <14546.c207646126@nixpkgs.nixlore.dev>
In-Reply-To: <14546@nixpkgs.nixlore.dev>
References: <14546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14546#issuecomment-207646126
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this should go to `staging` because `gnugrep` depends on `pcre` so this will rebuild every single package.
