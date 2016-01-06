From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libinput synaptics like configuration support
Date: Wed, 06 Jan 2016 18:48:07 +0000
Message-ID: <9920.c169417373@nixpkgs.nixlore.dev>
In-Reply-To: <9920@nixpkgs.nixlore.dev>
References: <9920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9920#issuecomment-169417373
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How would that work? Each Wayland compositor is responsible for configuring libinput, and they each have their own internal configuration formats.
