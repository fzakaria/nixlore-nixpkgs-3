From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.2.28 -> 6.0.6
Date: Mon, 01 Apr 2019 15:51:12 +0000
Message-ID: <53120.c478636178@nixpkgs.nixlore.dev>
In-Reply-To: <53120@nixpkgs.nixlore.dev>
References: <53120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53120#issuecomment-478636178
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, we can't bump virtualbox to 6.x if we can't get the tests to work.

There's too much that can break randomly and to test manually.

I'm not sure what exactly was dropped in virtualbox 6.0 - docs mention 32bit support (which is why they keep 5.2 around until 2020), but maybe this broke nested virtualization too.

@devhell if you can devote some time to debug this, it'd be much appreciated :-)
