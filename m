From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localtimed fails to set time zone
Date: Wed, 16 Nov 2022 14:25:17 +0000
Message-ID: <68489.c1317105196@nixpkgs.nixlore.dev>
In-Reply-To: <68489@nixpkgs.nixlore.dev>
References: <68489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68489#issuecomment-1317105196
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been using it successfully for a while now, you obviously need `geoclue` to be working, but other than that it should just work.

It can fail when geoclue doesn't provide a timezone, in which case you can just manually `timedatectl`. I've had this happen when on airplane wifi a couple times.
