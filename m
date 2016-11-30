From: "binarin" <binarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teensyduino: init at 1.31
Date: Wed, 30 Nov 2016 09:12:46 +0000
Message-ID: <20807.c263821472@nixpkgs.nixlore.dev>
In-Reply-To: <20807@nixpkgs.nixlore.dev>
References: <20807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20807#issuecomment-263821472
X-GitHub-Login: binarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails to build on i686. xdotool trick probably wouldn't work on MacOS, but at least you should try to support other linux variants- i686 and arm. And maybe throw error early on non-supported platforms.
