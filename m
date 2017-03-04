From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: My DNS setup no longer works.
Date: Sat, 04 Mar 2017 15:59:25 +0000
Message-ID: <23431.c284160344@nixpkgs.nixlore.dev>
In-Reply-To: <23431@nixpkgs.nixlore.dev>
References: <23431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23431#issuecomment-284160344
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 the initial list comes with the distribution tarball. Before, I used to initialize the list from GitHub. It's a bit more robust, but also more of a hassle to maintain. I'll look into adding that back. With the auto-update it's not too bad. You can always hard-code the IP to your chosen resolver to bypass the whole thing.
