From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sman: init at 0.2.0
Date: Sat, 11 Jan 2020 05:34:55 +0000
Message-ID: <76668.c573284096@nixpkgs.nixlore.dev>
In-Reply-To: <76668@nixpkgs.nixlore.dev>
References: <76668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76668#issuecomment-573284096
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed these issues in [`0.3.0`](https://github.com/jtojnar/sman/releases/tag/v0.3.0) but in the end I have decided to switch to `man --where --all $page | fzf | xargs man` instead.
