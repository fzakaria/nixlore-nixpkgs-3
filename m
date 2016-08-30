From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Cargo has incorrect hash
Date: Tue, 30 Aug 2016 08:49:49 +0000
Message-ID: <18102.c243374453@nixpkgs.nixlore.dev>
In-Reply-To: <18102@nixpkgs.nixlore.dev>
References: <18102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18102#issuecomment-243374453
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That just means that the new hash is correct _right now_. Usually it's caused by an impurity. There's no use in changing the hash every other day, we have to fix this impurity.
