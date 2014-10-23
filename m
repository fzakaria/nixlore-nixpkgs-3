From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable gnutls by default on pidgin
Date: Thu, 23 Oct 2014 11:00:53 +0000
Message-ID: <4602.c60222776@nixpkgs.nixlore.dev>
In-Reply-To: <4602@nixpkgs.nixlore.dev>
References: <4602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4602#issuecomment-60222776
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, looking at the build log, pidgin ATM uses the Mozilla libs for SSL. I guess it's possible to use gnutls instead... is there a reason for switching the default?
