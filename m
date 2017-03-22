From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Machine unbootable with ati_unfree driver
Date: Wed, 22 Mar 2017 16:06:02 +0000
Message-ID: <24210.c288449372@nixpkgs.nixlore.dev>
In-Reply-To: <24210@nixpkgs.nixlore.dev>
References: <24210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24210#issuecomment-288449372
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be due to the bump to Linux 4.9 by default. Pinning to 4.4 (default in 16.09) works.
