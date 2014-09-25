From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: optimising store breaks ruby?
Date: Thu, 25 Sep 2014 17:23:09 +0000
Message-ID: <4266.c56852908@nixpkgs.nixlore.dev>
In-Reply-To: <4266@nixpkgs.nixlore.dev>
References: <4266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4266#issuecomment-56852908
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the idea of unlinking hardlinks while copying.  I guess it would just mean removing the -d option on that line.  In theory it could break something else, but at least it would be more reproducible.
