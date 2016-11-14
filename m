From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: kubernetes update package and module
Date: Mon, 14 Nov 2016 14:11:04 +0000
Message-ID: <19023.c260344135@nixpkgs.nixlore.dev>
In-Reply-To: <19023@nixpkgs.nixlore.dev>
References: <19023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19023#issuecomment-260344135
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will push updated version this week, that runs them as systemd services
as before, I thought that's how you are supposed to run it based on coreos
configs, but based on Kelsey's hightower tutorials
https://github.com/kelseyhightower/kubernetes-the-hard-way it doesn't
matter.

On Mon, Nov 14, 2016, 11:54 AM Maarten Hoogendoorn notifications@github.com
wrote:

> @offlinehacker https://github.com/offlinehacker Can I ask why you have
> opted to run all these k8s components in docker containers, instead of
> running the binaries directly?
> 
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/19023#issuecomment-260305771, or mute
> the thread
> https://github.com/notifications/unsubscribe-auth/AAjvS7vRtIG35mCslHScUgI9xFCnaFgQks5q-D3tgaJpZM4KIRK9
> .
