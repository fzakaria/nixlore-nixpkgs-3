From: "aborsu" <aborsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Owncloud latest
Date: Thu, 26 Nov 2015 15:09:41 +0000
Message-ID: <10514.c159934974@nixpkgs.nixlore.dev>
In-Reply-To: <10514@nixpkgs.nixlore.dev>
References: <10514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10514#issuecomment-159934974
X-GitHub-Login: aborsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oups, not sure the rebase thing was a good idea...
@matejc about the trusted domain issue, if a trusted domain is set, you need to be accessing owncloud using that adress. So if you set trusted domain to aborsu.local, that is what you should type in your browser's address bar. (Or was that what you were doing? in which case I don't have that problem.)
I fixed an issue were if you didn't set it, it would require an empty string as a domain name.
If you unset it now it should accept connections using any domain name.
I also added the possibility to change the package used, it is set to owncloud70 by default.
