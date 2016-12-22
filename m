From: "dylanwh" <dylanwh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpdPackages.mod_perl: init at 2.0.10
Date: Thu, 22 Dec 2016 14:08:43 +0000
Message-ID: <21354.c268806565@nixpkgs.nixlore.dev>
In-Reply-To: <21354@nixpkgs.nixlore.dev>
References: <21354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21354#issuecomment-268806565
X-GitHub-Login: dylanwh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, bugzilla upstream is much farther along. For instance, I wouldn't make it depend on apache because the recommended way (by me) of running it is with Starman

https://metacpan.org/pod/distribution/Starman/script/starman
