From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradio-osmosdr: 0.1.4 -> 4d83c60, Added support for Soapysdr
Date: Wed, 09 Jan 2019 17:27:47 +0000
Message-ID: <53646.c452780563@nixpkgs.nixlore.dev>
In-Reply-To: <53646@nixpkgs.nixlore.dev>
References: <53646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53646#issuecomment-452780563
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@markuskowa i got told who in their IRC is the maintainer of gr-osmosdr (someone called `horizon`) but contacting that person didn't result in any kind of response.

here is the relevant excerpt of the chat:
```
[14:01:12] <betaboon> hello #osmocom, who or where would i contact about a new gr-osmosdr release, as the last release has been tagged in 2014 ?
[14:04:00] <neels> where = here is a good place. who: not sure, wait a bit and see what replies you get...
[14:04:46] <betaboon> neels: thanks for the headsup, I'll just idle here for a while :D
[14:13:11] <LaF0rge> betaboon: horizon is the person to talk to.
[14:13:52] <LaF0rge> betaboon: the osmocom-sdr@lists.osmocom.org mailing list is the right place for discussions about gr-osmosdr
[14:16:17] <betaboon> LaF0rge: thank you for the pointer to horizon 
[14:17:02] <betaboon> LaF0rge: regarding the mailing list: i found several attempts of discussions about the release issue on there all of which just ended unresolved
[14:17:15] <betaboon> eg: http://lists.osmocom.org/pipermail/osmocom-sdr/2018-June/001766.html
[14:18:43] <LaF0rge> betaboon: I'm sorry to hear it, but I guess there's not much to do othe than try to motivate the existing authors/maintainers :/
[14:20:10] <LaF0rge> betaboon: if the maintainer[s] loose interest, it may also be an option for somebody to step up - but then that person should at least be an existing developer who knows the codebase
[14:20:53] <betaboon> horizon: ^, any thoughts ?
```
