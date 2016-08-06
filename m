From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium won't start under a grsecurity kernel
Date: Sat, 06 Aug 2016 08:41:52 +0000
Message-ID: <17460.c238013111@nixpkgs.nixlore.dev>
In-Reply-To: <17460@nixpkgs.nixlore.dev>
References: <17460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17460#issuecomment-238013111
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So to recap, with 987f887 & `grsecurity.enable = true`, I get:

![image](https://cloud.githubusercontent.com/assets/3359345/17455753/eaea3e62-5bb9-11e6-81f7-9614395cb777.png)

Is that sufficient? And can we do better?
