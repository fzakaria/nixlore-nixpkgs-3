From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium won't start under a grsecurity kernel
Date: Thu, 04 Aug 2016 10:32:48 +0000
Message-ID: <17460.c237516274@nixpkgs.nixlore.dev>
In-Reply-To: <17460@nixpkgs.nixlore.dev>
References: <17460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17460#issuecomment-237516274
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oddly, turning on `security.grsecurity.enable` makes Chromium report that it's not adequately sandbox.

![image](https://cloud.githubusercontent.com/assets/3359345/17398860/d9818f7e-5a36-11e6-9f51-77e0a0952853.png)

If `security.grsecurity.enable = false`, then Chromium is happy even with #17485.

@jasom / @joachifm / @aszlig, any idea whether this is a red herring?
