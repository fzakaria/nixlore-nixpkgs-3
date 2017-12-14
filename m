From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skypeforlinux: fixing sha256
Date: Thu, 14 Dec 2017 15:01:24 +0000
Message-ID: <32667.c351735400@nixpkgs.nixlore.dev>
In-Reply-To: <32667@nixpkgs.nixlore.dev>
References: <32667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32667#issuecomment-351735400
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have confirmed that the package data did not change. If this happens again we could store and hash the unpacked deb.
