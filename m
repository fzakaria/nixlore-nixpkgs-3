From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Replace `assert` with `meta.broken`
Date: Sat, 03 Mar 2018 13:32:10 +0000
Message-ID: <36229.c370147791@nixpkgs.nixlore.dev>
In-Reply-To: <36229@nixpkgs.nixlore.dev>
References: <36229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36229#issuecomment-370147791
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 from time to time people use some kind of a deep override; it would be nice if a global deep override of `libxcb` to null worked in a comprehensible way.

What is the benefit of not putting this condition into `meta.broken`?
