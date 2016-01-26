From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: System switching overwrites user-set autorepeat
Date: Tue, 26 Jan 2016 13:50:52 +0000
Message-ID: <9364.c175024330@nixpkgs.nixlore.dev>
In-Reply-To: <9364@nixpkgs.nixlore.dev>
References: <9364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9364#issuecomment-175024330
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does `xset` not change the settings for hotplugged keyboards? Because if not it is probably the safest way to apply that configuration (without having to restart the server and all dependencies/programs), right?
