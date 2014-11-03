From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ZFS improvements
Date: Mon, 03 Nov 2014 15:40:38 +0000
Message-ID: <4807.c61496225@nixpkgs.nixlore.dev>
In-Reply-To: <4807@nixpkgs.nixlore.dev>
References: <4807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4807#issuecomment-61496225
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric Oh, is it because of adding the `isBigEndian` definition? I'm wondering if there is a better way to do that then, seeing that it doesn't make sense to rebuild everything just because I'm adding a utility function...
