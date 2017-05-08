From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: enableSSL description: clarify that HTTP is disabled; #25533
Date: Mon, 08 May 2017 02:05:09 +0000
Message-ID: <25604.c299755564@nixpkgs.nixlore.dev>
In-Reply-To: <25604@nixpkgs.nixlore.dev>
References: <25604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25604#issuecomment-299755564
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc - What do you mean by "create a second one for port 80"?  Do you mean creating a separate virtualHost with the same serverName?  I haven't tried it, but I don't know of any reason it wouldn't work.  (You'd have to give it a different name in the virtualHosts set (e.g., "www.example.com-HTTP") and then set the hostname explicitly with the serverName option, but I'd expect that to Just Work.)
