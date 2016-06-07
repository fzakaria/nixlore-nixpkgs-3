From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Default fonts configuration not working
Date: Tue, 07 Jun 2016 11:40:52 +0000
Message-ID: <16026.c224255492@nixpkgs.nixlore.dev>
In-Reply-To: <16026@nixpkgs.nixlore.dev>
References: <16026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16026#issuecomment-224255492
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it is not a problem with the configuration files.
It could be a fontconfig cache issue, does manually clearing the cache (`fc-cache -rv`) improve the situation?
