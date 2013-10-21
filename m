From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: allow to specify which package to use
Date: Mon, 21 Oct 2013 09:00:07 +0000
Message-ID: <1099.c26701533@nixpkgs.nixlore.dev>
In-Reply-To: <1099@nixpkgs.nixlore.dev>
References: <1099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1099#issuecomment-26701533
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So what's your suggestion? We could make package nginxFull that includes all nginx plugins, i do not agree that making tons of options for every nginx plugin is nice. Still i think overriding nginx is a way to go, but i think nginxFull package should be made and put into attribute documentation that it's avalible.
