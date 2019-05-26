From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Abstract services.foo.database?
Date: Sun, 26 May 2019 10:13:23 +0000
Message-ID: <62073.c495986207@nixpkgs.nixlore.dev>
In-Reply-To: <62073@nixpkgs.nixlore.dev>
References: <62073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62073#issuecomment-495986207
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm definetely in favor that idea! This is one the problems that cause (IMHO) too much duplications in our modules and I had to fix issues with units relying on `postgresql.service` too often when using a database on a different machine :+1:
