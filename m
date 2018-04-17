From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ELK 5.6.9 & 6.2.4 & fixes for elasticsearch6 and logstash6 not starting up
Date: Tue, 17 Apr 2018 23:01:40 +0000
Message-ID: <36456.c382184088@nixpkgs.nixlore.dev>
In-Reply-To: <36456@nixpkgs.nixlore.dev>
References: <36456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36456#issuecomment-382184088
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If only package version bump, looks pretty ok, right?
Would be nice to have tests to make sure both es5 and es6 setups are working. Also, would be great to hardcode user (like in all other nix services).
