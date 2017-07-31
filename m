From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postage: init at 3.2.17 & add NixOS module
Date: Mon, 31 Jul 2017 21:24:02 +0000
Message-ID: <27796.c319200801@nixpkgs.nixlore.dev>
In-Reply-To: <27796@nixpkgs.nixlore.dev>
References: <27796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27796#issuecomment-319200801
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also added a `localOnly` option and default it to `true`.

The PR is ready to be reviewed again and merged if nothing comes up.

@nunziotocci when do you expect to publish a new release? If it's soon we could wait a bit with merging this and immediately package the new release. 
P.S. in the postage release notes you can also mention that it's tested on NixOS.
