From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/krb5: krb5 and services.kerberos_server are at odds with each other
Date: Tue, 19 Jul 2022 10:00:55 +0000
Message-ID: <29623.c1188853977@nixpkgs.nixlore.dev>
In-Reply-To: <29623@nixpkgs.nixlore.dev>
References: <29623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29623#issuecomment-1188853977
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this was indeed fixed by the linked PRs. If you configure both Kerberos client and KDC, you will get MIT for both out of the box (I have this on my systems) and can switch them both to Heimdal if desired.
