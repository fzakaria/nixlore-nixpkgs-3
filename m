From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [WIP/RFC] update firefox on 17.09
Date: Fri, 22 Dec 2017 22:25:17 +0000
Message-ID: <32956.c353684117@nixpkgs.nixlore.dev>
In-Reply-To: <32956@nixpkgs.nixlore.dev>
References: <32956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32956#issuecomment-353684117
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be great if we could see the impact of nss / nspr update but it's a very heavy rebuild. FTR I built and used both x86_64-linux and i686-linux versions of firefox built from this PR, but not all of the dependent packages (which, among a whole bunch of others, include firefox-esr, torbrowser, chromium).

WIP label was added on the account of not having ran a full rebuild and the changes I anticipated might be required to build rust from source.
