From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mitmproxy is broken, likely everywhere, due to releases moving
Date: Mon, 09 May 2016 16:56:12 +0000
Message-ID: <15041.c217922786@nixpkgs.nixlore.dev>
In-Reply-To: <15041@nixpkgs.nixlore.dev>
References: <15041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15041#issuecomment-217922786
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recommend you use the GitHub archive. While wheel support is added we should keep the amount of wheels in Nixpkgs to a minimum. The reason support was added was because packages exist that cannot be build with setuptools.
