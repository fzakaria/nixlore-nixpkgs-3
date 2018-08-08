From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Redshift, localtime can't talk to geoclue
Date: Wed, 08 Aug 2018 16:26:00 +0000
Message-ID: <44725.c411467682@nixpkgs.nixlore.dev>
In-Reply-To: <44725@nixpkgs.nixlore.dev>
References: <44725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44725#issuecomment-411467682
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, some other people have reported (https://github.com/jonls/redshift/issues/636) that geoclue is crashing when redshift tries to connect with it. This is actually consistent with what I'm seeing - the geoclue service also seems to be restarting constantly, although I don't get any crash message.
