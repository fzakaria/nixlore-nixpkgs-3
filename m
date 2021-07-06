From: "johndpope" <johndpope@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GDBus.Error:org.freedesktop.DBus.Error.NoReply: Message recipient disconnected from message bus without replying
Date: Tue, 06 Jul 2021 12:21:57 +0000
Message-ID: <65235.c874712543@nixpkgs.nixlore.dev>
In-Reply-To: <65235@nixpkgs.nixlore.dev>
References: <65235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65235#issuecomment-874712543
X-GitHub-Login: johndpope
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's a flow on effect of wrong permissions on color profile. 

/etc/polkit-1/localauthority.conf.d/02-allow-colord.conf (if this permissions are incorrect) software updates won't work.
https://unix.stackexchange.com/questions/458478/policy-kit-isnt-working-properly
