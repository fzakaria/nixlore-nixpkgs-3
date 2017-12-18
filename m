From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Whisker Menu doesn't update after rebuild
Date: Mon, 18 Dec 2017 18:54:40 +0000
Message-ID: <23345.c352523564@nixpkgs.nixlore.dev>
In-Reply-To: <23345@nixpkgs.nixlore.dev>
References: <23345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23345#issuecomment-352523564
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has invalidation mechanism, see: https://github.com/gottcode/xfce4-whiskermenu-plugin/blob/baf8c236d8de8e3d10fb03480abb54d16fe4cad4/panel-plugin/plugin.cpp#L270
