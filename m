From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam broken with radeon (foss) drivers
Date: Mon, 27 Jul 2015 21:08:11 +0000
Message-ID: <9003.c125342836@nixpkgs.nixlore.dev>
In-Reply-To: <9003@nixpkgs.nixlore.dev>
References: <9003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9003#issuecomment-125342836
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A-ha! Try enabling `hardware.opengl.driSupport32Bit`
