From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CVE-2013-7439: some packages containing copied code might be vulnerable
Date: Thu, 16 Apr 2015 16:39:36 +0000
Message-ID: <7408.c93780671@nixpkgs.nixlore.dev>
In-Reply-To: <7408@nixpkgs.nixlore.dev>
References: <7408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7408#issuecomment-93780671
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, sorry, I was confused by the fact that the oss-security announcement was so recent.

I only mention it's a macro because replaceDependencies has been on my mind, and I think this is a case where that wouldn't work if anyone was thinking of using it.
