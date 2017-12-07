From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird: 52.4.0 -> 52.5.0 [Critical security fixes]
Date: Thu, 07 Dec 2017 00:02:39 +0000
Message-ID: <32017.c349816117@nixpkgs.nixlore.dev>
In-Reply-To: <32017@nixpkgs.nixlore.dev>
References: <32017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32017#issuecomment-349816117
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW, I was just entertained by the [system requirements I discovered](https://www.mozilla.org/en-US/thunderbird/52.0/system-requirements/):
>> Thunderbird will not run **at all** without the following libraries or packages:
>> - [...]
>> - PulseAudio

I hope they mean the header files, not the daemon. The latter would be
rather strange.

Also a link to #29250.
