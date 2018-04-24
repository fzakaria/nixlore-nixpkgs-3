From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kde_applications: 17.12.3 -> 18.04.0
Date: Tue, 24 Apr 2018 11:35:51 +0000
Message-ID: <39257.c383899106@nixpkgs.nixlore.dev>
In-Reply-To: <39257@nixpkgs.nixlore.dev>
References: <39257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39257#issuecomment-383899106
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had some time to look at the remaining failure.
Maintainers in `kholidays` was not a list.

Fixed and squashed with the commit that moved `kholidays`.
