From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: broadcom driver doesn't build with generated config
Date: Mon, 25 Jan 2016 07:00:48 +0000
Message-ID: <12595.c174420612@nixpkgs.nixlore.dev>
In-Reply-To: <12595@nixpkgs.nixlore.dev>
References: <12595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12595#issuecomment-174420612
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know why it has stopped working, but anyway, passing this as a string wasn't a good idea. Hacked a fix and pushed to master and 15.09.
