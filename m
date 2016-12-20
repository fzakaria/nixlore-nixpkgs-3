From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: disable socket activation by default
Date: Tue, 20 Dec 2016 15:39:07 +0000
Message-ID: <21303.c268274961@nixpkgs.nixlore.dev>
In-Reply-To: <21303@nixpkgs.nixlore.dev>
References: <21303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21303#issuecomment-268274961
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simply enable docker and then run `systemctl restart docker`. I'm not actually  running NixOS currently, this is just something we should've done a long time ago.

On December 20, 2016 2:39:48 PM GMT+01:00, "Jörg Thalheim" <notifications@github.com> wrote:
>Can you give a configuration, where I can reproduce this issue? What is
>the state of `systemctl status docker.socket` in this case?
>
>--
>You are receiving this because you were mentioned.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/21303#issuecomment-268245269
