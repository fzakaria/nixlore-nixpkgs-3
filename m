From: "akamaus" <akamaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: loginctl attach fails with "Could not attach device: Read-only file system" message
Date: Sat, 02 May 2020 16:22:17 +0000
Message-ID: <86581.c622978554@nixpkgs.nixlore.dev>
In-Reply-To: <86581@nixpkgs.nixlore.dev>
References: <86581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86581#issuecomment-622978554
X-GitHub-Login: akamaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's ok for these rules to be persistent. Basically you arrange your input devices and gpus to different seats once and then work for long time in this setting.

>Care to open a discussion upstream?

You mean persistent vs ephemeral? I guess It's a question of usability and I have no experience with multiseat.

BTW, in the meanwhile I tried a dirty hack of remounting /nix/store rw. To my surprise, problem persists.
