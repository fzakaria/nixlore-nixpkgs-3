From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-httpd: formating the config file
Date: Tue, 08 Sep 2020 18:24:17 +0000
Message-ID: <56286.c689055003@nixpkgs.nixlore.dev>
In-Reply-To: <56286@nixpkgs.nixlore.dev>
References: <56286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56286#issuecomment-689055003
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maybe @4z3 can check since he also wrote the nginx formater

I'm not familiar with Apache syntax, so I cannot tell whether the formatter is correct :)

Also, I haven't written the nginx formatter but only integrated [1connect/nginx-config-formatter](https://github.com/1connect/nginx-config-formatter). The awk script got introduced in https://github.com/NixOS/nixpkgs/pull/59181.  That said, I do think that the awk scripts are pretty self-explanatory.  Whether this simple reindenting is enough, though, is a question I don't want to answer.. :D

As for the sed script, why hasn't it been incorporated into the awk script if already going that route?
