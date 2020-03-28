From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wofi: fixes bad patch hash
Date: Sat, 28 Mar 2020 23:24:30 +0000
Message-ID: <83535.c605532922@nixpkgs.nixlore.dev>
In-Reply-To: <83535@nixpkgs.nixlore.dev>
References: <83535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83535#issuecomment-605532922
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I understand why I've made the mistake and how to not reproduce it:

 - Change the hash with some 0 to be sure it downloads it
 - I will always try on my second computer every derivation before submitting them

Sorry about that !
