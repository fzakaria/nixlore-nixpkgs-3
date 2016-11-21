From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: how to subscribe to security advisory notices for nixpkgs / nixos?
Date: Mon, 21 Nov 2016 22:34:04 +0000
Message-ID: <13515.c262089074@nixpkgs.nixlore.dev>
In-Reply-To: <13515@nixpkgs.nixlore.dev>
References: <13515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13515#issuecomment-262089074
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Security advisories from 2016-11-21 22:28 UTC

The following issues have been resolved in NixOS in unstable and
release-16.09. They remain potentially vulnerable on older major releases.

These patches will be released to the unstable and release-16.09 channels when
Hydra finishes building the "tested" job for each channel:

 - https://hydra.nixos.org/job/nixos/release-16.09/tested
 - https://hydra.nixos.org/job/nixos/trunk-combined/tested

master|release-16.09|Subject|Notes
---|---|---|---
e38b74ba89d3d03e01ee751131d2a6dc316ac33a|f0699f7706b016d9ad37da4e062ac13ce7940393|grsecurity: work around for #20490|(Included so grsecurity users affected by #20490 know)
d3b8a77834e53d16bb11774a1aa3036a0d0f7555|606701bda5023e8b6739738040ec8144f4dc3ba4|linux: 4.4.32 -> 4.4.33|n/a
250224bf019fd1a96dbe66b36b19f1e45bb662cd|934e314246633683d91c2425a769f6f47c4b2f5c|linux: 4.8.8 -> 4.8.9|n/a
1376aeba42e405d61fd72b2382d005bc4e553ea2|417e04f0372a25b5621d6649dd5c3c47e518a1cb|monit: 5.19.0 -> 5.20.0 for CVE-2016-7067|n/a
db66a95e5b704b8c1e9c55f186f1dccbfb6ce580|b20a4b08bc5d7dbf3c1bb3f1502d8b0f4ca53771|ntp: 4.2.8p8 -> 4.2.8p9|[release notes](http://support.ntp.org/bin/view/Main/SecurityNotice#November_2016_ntp_4_2_8p9_NTP_Se)
703deb0bc0dfaa352ebba98adcc6f770f5963c9d|53eb53577f64d64ec3f75418c937a6b83a0f1af3|slock: 1.3 -> 1.4|CVE-2016-6866
d045f8b4860c0ea7311a05188ab6d472cefbfca7|b0a4aad87be412c4b166f6a1ea8229b9c0ff80c3|thunderbird: maintenance 45.4.0 -> 45.5.0|n/a
e9549d293cef520a5f74ca8203778d89911f1400|759620505595d72879d1d8c74a59c0868cce8f71|wireshark: 2.2.0 -> 2.2.2|n/a


If you'd like to participate in the next security vulnerability
roundup, as always, please leave a comment at #20462.
