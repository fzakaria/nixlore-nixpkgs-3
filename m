From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs performance regression
Date: Thu, 05 Mar 2015 10:09:05 +0000
Message-ID: <3594.c77337987@nixpkgs.nixlore.dev>
In-Reply-To: <3594@nixpkgs.nixlore.dev>
References: <3594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3594#issuecomment-77337987
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it could be because of nodePackages.
On Mar 5, 2015 11:03 AM, "Eelco Dolstra" notifications@github.com wrote:

> The OOMs may have started here: b2fdcf8
> https://github.com/NixOS/nixpkgs/commit/b2fdcf801ce08bf0c44e63bafe8ae2c720704da7
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/3594#issuecomment-77337191.
