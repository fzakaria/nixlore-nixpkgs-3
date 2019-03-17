From: "jacereda" <jacereda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdk-pixbuf: make x11 optional, disabled on darwin
Date: Sun, 17 Mar 2019 09:49:50 +0000
Message-ID: <57683.c473649954@nixpkgs.nixlore.dev>
In-Reply-To: <57683@nixpkgs.nixlore.dev>
References: <57683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57683#issuecomment-473649954
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess some mechanism to specify user preferences would be needed. Something like `config.avoidX11`?
