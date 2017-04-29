From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pulseaudio: enable if sound is enabled
Date: Sat, 29 Apr 2017 20:08:26 +0000
Message-ID: <25077.c298191548@nixpkgs.nixlore.dev>
In-Reply-To: <25077@nixpkgs.nixlore.dev>
References: <25077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25077#issuecomment-298191548
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, it doesn't work too well with other pro-audio software, adds
perceptible latency and stutter.

I thought it'd work well to mix pulseaudio and jackd using option 4 here:
http://jackaudio.org/faq/pulseaudio_and_jack.html

(Didn't test it)
