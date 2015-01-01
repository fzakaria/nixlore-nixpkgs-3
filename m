From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent kerberos changes do not work on Darwin
Date: Thu, 01 Jan 2015 01:43:14 +0000
Message-ID: <5512.c68478128@nixpkgs.nixlore.dev>
In-Reply-To: <5512@nixpkgs.nixlore.dev>
References: <5512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5512#issuecomment-68478128
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is at least one package that depends on `kerberos` being a string, and not `null`.
