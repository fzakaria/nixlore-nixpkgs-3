From: "chekoopa" <chekoopa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox doesn't build (store corruption?)
Date: Tue, 01 May 2018 10:50:16 +0000
Message-ID: <39730.c385645393@nixpkgs.nixlore.dev>
In-Reply-To: <39730@nixpkgs.nixlore.dev>
References: <39730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39730#issuecomment-385645393
X-GitHub-Login: chekoopa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann Yes, I've checked that. No errors.

The issue is resolved by full reinstallation and getting rid of brtfs subvolumes for /var, /tmp, /home, which could trigger abnormal behavior.
