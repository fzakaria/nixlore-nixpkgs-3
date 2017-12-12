From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: enable webrender
Date: Tue, 12 Dec 2017 10:31:50 +0000
Message-ID: <32515.c351011187@nixpkgs.nixlore.dev>
In-Reply-To: <32515@nixpkgs.nixlore.dev>
References: <32515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32515#issuecomment-351011187
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir WebRender works just fine for me.  You need to enable both the `layers.acceleration.force-enabled` and `gfx.webrender.enabled` options though.

![2017-12-12-112829_2280x1920_scrot](https://user-images.githubusercontent.com/313929/33879851-f4de3c7a-df2f-11e7-9728-79efca3d4e59.png)
