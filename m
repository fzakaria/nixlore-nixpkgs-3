From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice: broken build
Date: Thu, 14 Jun 2018 14:10:01 +0000
Message-ID: <37619.c397309605@nixpkgs.nixlore.dev>
In-Reply-To: <37619@nixpkgs.nixlore.dev>
References: <37619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37619#issuecomment-397309605
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was broken by the xmlsec minor version upgrade in 45eeb247019d6f05626ca06b9ea155fc2d8805a9
If anyone needs a quick fix, just revert that.
