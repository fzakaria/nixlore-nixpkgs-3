From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] guacamole: init at 0.9.14
Date: Fri, 12 Oct 2018 11:59:18 +0000
Message-ID: <48140.c429301931@nixpkgs.nixlore.dev>
In-Reply-To: <48140@nixpkgs.nixlore.dev>
References: <48140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48140#issuecomment-429301931
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Shados : yes, indeed, \# 1 is what I labelled "structured config". That was a quick first pass to allow incrementally building this (there is quite a lot of settings in the doc), leaving `propertiesExtraText` and an eventual/similar per `connection` entry for the user mapping for yet unsupported settings.

\# 2: Nice idea for the passwords. I was wondering how to do just that without leaking into the store. And what nice is that we get the path itself as a easily grep-able / sed-able unique key to leave in the to-be-processed file.
