From: "fuzzy-id" <fuzzy-id@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.extraHosts is overwritten by containers
Date: Wed, 04 Nov 2015 14:34:09 +0000
Message-ID: <10822.c153745190@nixpkgs.nixlore.dev>
In-Reply-To: <10822@nixpkgs.nixlore.dev>
References: <10822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10822#issuecomment-153745190
X-GitHub-Login: fuzzy-id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My fault it actually works. I simply forgot to import the file where I defined `networking.extraHosts`.
