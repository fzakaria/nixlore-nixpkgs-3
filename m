From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud module: init
Date: Tue, 25 Sep 2018 13:05:14 +0000
Message-ID: <47159.c424334822@nixpkgs.nixlore.dev>
In-Reply-To: <47159@nixpkgs.nixlore.dev>
References: <47159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47159#issuecomment-424334822
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the clarification. I guess it's fine to leave it of of this PR for now.

@eqyiel Do you want to extend the test, and add some backed by psql and mysql, possibly using redis as well?
It would be great to exercise nextcloud a bit more, to make sure some things don't break in a future update.
