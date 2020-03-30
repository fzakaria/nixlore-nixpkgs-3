From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zenith: init at 0.8.0
Date: Mon, 30 Mar 2020 09:47:19 +0000
Message-ID: <83183.c605898044@nixpkgs.nixlore.dev>
In-Reply-To: <83183@nixpkgs.nixlore.dev>
References: <83183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83183#issuecomment-605898044
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you can't fix the build on aarch64 you should probably adjust `meta.platforms`
(maybe to `platforms.x86`?)
