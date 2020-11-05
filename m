From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osu-lazer: init at 2020.714.0
Date: Thu, 05 Nov 2020 15:54:07 +0000
Message-ID: <85021.c722465430@nixpkgs.nixlore.dev>
In-Reply-To: <85021@nixpkgs.nixlore.dev>
References: <85021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85021#issuecomment-722465430
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm mentioning this here because maybe it's a packaging bug, it looks like none of the networked functionality of osu is working - downloading beatmaps, making an osu account, etc. Anyone else observing this? I'm guessing this might be because of the disabled tamper-detection?

Kind of makes it unusable since you need to have osu to even make an osu account, which is necessary even to download beatmaps out-of-band :)
