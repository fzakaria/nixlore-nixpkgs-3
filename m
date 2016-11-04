From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cjdns needs grsec permissions added
Date: Fri, 04 Nov 2016 13:24:12 +0000
Message-ID: <20146.c258429683@nixpkgs.nixlore.dev>
In-Reply-To: <20146@nixpkgs.nixlore.dev>
References: <20146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20146#issuecomment-258429683
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nodejs is covered by https://github.com/NixOS/nixpkgs/pull/19951. As for setcap, cjdns currently runs as root. I'd think that setcap would be required for running as non-root regardless of grsec.
