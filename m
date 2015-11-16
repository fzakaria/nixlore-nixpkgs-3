From: "umazalakain" <umazalakain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission service: `mkdir -p` and `chmod` the download and incomplete dirs provided by users
Date: Mon, 16 Nov 2015 13:12:57 +0000
Message-ID: <10158.c157024329@nixpkgs.nixlore.dev>
In-Reply-To: <10158@nixpkgs.nixlore.dev>
References: <10158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10158#issuecomment-157024329
X-GitHub-Login: umazalakain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was planning to update the PR this weekend but other stuff came up, it's on my todo list though.

Regarding the creation of dirs outside `/var/lib/transmission`: it's not transmission which creates the dirs, and it requires the user to explicitly say they want to use those. If I recall correctly, other services do a similar thing.
