From: "memberbetty" <memberbetty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildLayeredImage: layers should have a consistent order
Date: Fri, 22 Feb 2019 17:43:12 +0000
Message-ID: <53515.c466482650@nixpkgs.nixlore.dev>
In-Reply-To: <53515@nixpkgs.nixlore.dev>
References: <53515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53515#issuecomment-466482650
X-GitHub-Login: memberbetty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure how this relates to the amount of data being uploaded to a registry, but when I make a one character change, the upload process still uploads the size of the image. (checked via bandwidth monitoring tools).

My expectation is that only a single layer would be uploaded.
