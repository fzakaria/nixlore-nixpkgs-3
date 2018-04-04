From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: EmojiOne color font appears black and white in IBus emoji chooser
Date: Wed, 04 Apr 2018 13:18:15 +0000
Message-ID: <38413.c378596379@nixpkgs.nixlore.dev>
In-Reply-To: <38413@nixpkgs.nixlore.dev>
References: <38413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38413#issuecomment-378596379
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EmojiOne still won't have color support. See https://www.colorfonts.wtf/ for details -- FreeType only supports CBDT fonts and both Twemoji and Emoji One use SVG. After #36371 lands in unstable you may use Noto Fonts Emoji.
