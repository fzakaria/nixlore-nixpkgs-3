From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bumblebee service: Fix pmMethod bbswitch check
Date: Mon, 20 Feb 2017 13:18:43 +0000
Message-ID: <23014.c281077117@nixpkgs.nixlore.dev>
In-Reply-To: <23014@nixpkgs.nixlore.dev>
References: <23014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23014#issuecomment-281077117
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ouch, `nouveau` is accidential leak of my [out-of-tree patches](https://github.com/Bumblebee-Project/Bumblebee/pull/820). Thanks!
