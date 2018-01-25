From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: add dependency on kerberos
Date: Thu, 25 Jan 2018 22:22:18 +0000
Message-ID: <33706.c360620431@nixpkgs.nixlore.dev>
In-Reply-To: <33706@nixpkgs.nixlore.dev>
References: <33706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33706#issuecomment-360620431
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just rebuild my Google Chrome package with this change and it still works fine on my NixOS install. I have not tested kerberos though, I have never used it, so I will just that @catern has tested it succesfully before submitting this pull request. I also checked the Chromium package and saw that it already includes the kerberos dependency, so it really ought to also be in the Google Chrome package. So if anyone with merge rights can merge this pull request, that would be appreciated.
