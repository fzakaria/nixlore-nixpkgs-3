From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: heavy screen flickering in recording
Date: Tue, 12 Feb 2019 17:12:27 +0000
Message-ID: <43434.c462847606@nixpkgs.nixlore.dev>
In-Reply-To: <43434@nixpkgs.nixlore.dev>
References: <43434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43434#issuecomment-462847606
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still can reproduce it.

NixOS 18.09.2132.109a28ab954 
20J4000XGE ThinkPad L470
Intel i7-7500U (4) @ 3.500GHz
Intel HD Graphics 620

and on

NixOS 18.09.2137.168cbb39691
2325BP9 ThinkPad X230
Intel i5-3320M (4) @ 3.300GHz
Intel 3rd Gen Core processor Graphics Controller

The [GNOME screencast](https://help.gnome.org/users/gnome-help/stable/screen-shot-record.html.en) feature don't has this issue, but record only 30 seconds.
