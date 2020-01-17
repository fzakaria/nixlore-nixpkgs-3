From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Sort the maintainer-list
Date: Fri, 17 Jan 2020 06:30:34 +0000
Message-ID: <77784.c575488791@nixpkgs.nixlore.dev>
In-Reply-To: <77784@nixpkgs.nixlore.dev>
References: <77784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77784#issuecomment-575488791
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> @alyssais not sure the situation you describe can happen without
>> causing a merge conflict.
>
>You might be right... How come all-packages.nix is the way it is, then?

1. Group by topic, in a way that is similar but slightly different from the directory structure.

2. Get some entries that are close to each other because they make so much sense together (at some point it was clang+llvm when there was only initial support, I think).

3. Make re-sorting prohibitively expensive because of merge conflicts and churn.

4. Observe that the file is so large people just search and insert if it (locally) looks like the correct place.

…
