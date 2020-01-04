From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 19.2.7 -> 19.3.1
Date: Sat, 04 Jan 2020 22:50:55 +0000
Message-ID: <76496.c570826672@nixpkgs.nixlore.dev>
In-Reply-To: <76496@nixpkgs.nixlore.dev>
References: <76496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76496#issuecomment-570826672
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be fine to keep it.  It's more conservative because it's keyed to the entire closure of Mesa, but less error prone because drivers don't have to explicitly query the build-id of dependencies like llvm.

We can drop it next time or whenever it stops trivially applying.
