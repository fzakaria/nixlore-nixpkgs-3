From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bluetooth not working (DBus permission issue)
Date: Wed, 18 Jan 2017 00:27:49 +0000
Message-ID: <20864.c273345243@nixpkgs.nixlore.dev>
In-Reply-To: <20864@nixpkgs.nixlore.dev>
References: <20864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20864#issuecomment-273345243
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to me that dbus has to be restarted in order to load bluez's configuration policies. Does the problems persist after reboot?
