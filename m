From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium won't start under a grsecurity kernel
Date: Thu, 04 Aug 2016 15:41:21 +0000
Message-ID: <17460.c237593222@nixpkgs.nixlore.dev>
In-Reply-To: <17460@nixpkgs.nixlore.dev>
References: <17460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17460#issuecomment-237593222
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @obadz so to be clear, without grsecurity you're getting network, PID, and user namespacing?

Withour grsecurity, I get this:

![image](https://cloud.githubusercontent.com/assets/3359345/17408175/288312a2-5a62-11e6-81b7-880ff5c304e5.png)

_(By the way, this is trivially reproducible with the VM config file I pasted above)_
