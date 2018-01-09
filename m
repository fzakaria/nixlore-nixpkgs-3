From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Double quoting in program wrappers
Date: Tue, 09 Jan 2018 00:34:06 +0000
Message-ID: <33625.c356141783@nixpkgs.nixlore.dev>
In-Reply-To: <33625@nixpkgs.nixlore.dev>
References: <33625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33625#issuecomment-356141783
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have fixed two cases that were in my store, `hplip` in fe05782a4f5d8fc277238e5c615e5dfc3fdd3cf5, and `mercurialFull` in 2e285a3e6cf23d8df398ad5540d9ad24fb80d033. I have found no cases of `export FOO=""/path/to/thing""`. If you have more examples, please post them.
