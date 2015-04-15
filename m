From: "cwoac" <cwoac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow allowing local access to mysqld socket
Date: Wed, 15 Apr 2015 14:38:00 +0000
Message-ID: <7378.c93425895@nixpkgs.nixlore.dev>
In-Reply-To: <7378@nixpkgs.nixlore.dev>
References: <7378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7378#issuecomment-93425895
X-GitHub-Login: cwoac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I realised that if you changed your choice and switched with the old code, it would not update the permissions until you restarted (as mkdir will not update the permissions if the directory already exists).
