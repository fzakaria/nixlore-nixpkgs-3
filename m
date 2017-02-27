From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why are there two wpa_supplicant option sets?
Date: Mon, 27 Feb 2017 11:03:43 +0000
Message-ID: <22401.c282690824@nixpkgs.nixlore.dev>
In-Reply-To: <22401@nixpkgs.nixlore.dev>
References: <22401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22401#issuecomment-282690824
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I'm not really sure how to merge these modules properly.. I don't like breaking backward compatibility in `networking.wireless` so that merging the modules isn't easy. I'd personally prefer removing `supplicant` in 17.03 and having the missing options from `supplicant` merged into `networking.wireless` for 17.09.

@ts468 what do you think?
