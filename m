From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Mon, 25 May 2020 09:44:16 +0000
Message-ID: <87814.c633483878@nixpkgs.nixlore.dev>
In-Reply-To: <87814@nixpkgs.nixlore.dev>
References: <87814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87814#issuecomment-633483878
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My "dumb" bisection showed
>>>
There are only 'skip'ped commits left to test.
The first bad commit could be any of:
26f635d39aa69b740c938349f8034b281a6663ca
42b203573072bc0df6285c1a3dd458eaaffd84dd
c71ab32a678a98ce1ec069956bc55d6ea606f55c
f29919da616a51d805ef1cf3800d023d9d00e2dc
4b2ab665fbeb28b9837e920841ca81c570dfbdd4
We cannot bisect more!

and all of that are his commits around pkgconf(ig), so I'd hope he might know easily what got wrong in particular.
