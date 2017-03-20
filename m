From: "mbbx6spp" <mbbx6spp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx service: add commonHttpConfig option
Date: Mon, 20 Mar 2017 17:05:43 +0000
Message-ID: <23279.c287827656@nixpkgs.nixlore.dev>
In-Reply-To: <23279@nixpkgs.nixlore.dev>
References: <23279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23279#issuecomment-287827656
X-GitHub-Login: mbbx6spp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this going to make it into 17.03? @globin if you want to change it to prependHttpConfig you should make sure it goes all the way on the top. I didn't want to mess with the ordering too much. If it changes, please provide an update here and update the docs.
