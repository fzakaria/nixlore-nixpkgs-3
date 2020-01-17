From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 80: sudo-1.8.28: 2 advisories
Date: Fri, 17 Jan 2020 14:17:47 +0000
Message-ID: <77272.c575643612@nixpkgs.nixlore.dev>
In-Reply-To: <77272@nixpkgs.nixlore.dev>
References: <77272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77272#issuecomment-575643612
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd consider both CVEs not as a security bug at all. Anyone who has "runas all" privileges is expected to run code as any user. If a non-existent or blocked user belongs to "any user" is a matter of interpretation.
