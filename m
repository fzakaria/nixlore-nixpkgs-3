From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inkscape segfauls on start
Date: Thu, 21 Mar 2019 12:07:02 +0000
Message-ID: <57990.c475204181@nixpkgs.nixlore.dev>
In-Reply-To: <57990@nixpkgs.nixlore.dev>
References: <57990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57990#issuecomment-475204181
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like a duplicate of https://github.com/NixOS/nixpkgs/issues/54278. You need to make sure Inkscape uses the same gkd-pixbuf as the impure loaders from your environment.
