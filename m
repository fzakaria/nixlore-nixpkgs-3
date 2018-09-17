From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vivaldi: 1.15.1147.42-1 -> 1.15.1147.64-1
Date: Mon, 17 Sep 2018 13:36:01 +0000
Message-ID: <46758.c422018789@nixpkgs.nixlore.dev>
In-Reply-To: <46758@nixpkgs.nixlore.dev>
References: <46758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46758#issuecomment-422018789
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vivaldi is unfree, but we can try to build the codecs:
@GrahamcOfBorg build vivaldi-ffmpeg-codecs
