From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Synaptics touchpad enabled even though I explicitly configured it not to be
Date: Wed, 02 Nov 2016 12:40:54 +0000
Message-ID: <19560.c257853073@nixpkgs.nixlore.dev>
In-Reply-To: <19560@nixpkgs.nixlore.dev>
References: <19560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19560#issuecomment-257853073
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

should this be encapsulated into an option / included in `synaptics.enable = false;`?
