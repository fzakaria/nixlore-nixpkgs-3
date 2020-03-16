From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Munin: ability to use plugins from munin-contrib
Date: Mon, 16 Mar 2020 11:59:12 +0000
Message-ID: <17895.c599496919@nixpkgs.nixlore.dev>
In-Reply-To: <17895@nixpkgs.nixlore.dev>
References: <17895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17895#issuecomment-599496919
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO this isn't fully resolved until `munin-contrib` is also packaged so users don't have to manually download it and fish individual plugins out of it for use with `extraPlugins` -- this should be pretty simple, I just haven't had the bandwidth to do it.
