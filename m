From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kubernetes: bootstrap process is hacked-up together and broken
Date: Wed, 04 Sep 2019 22:09:42 +0000
Message-ID: <61135.c528110132@nixpkgs.nixlore.dev>
In-Reply-To: <61135@nixpkgs.nixlore.dev>
References: <61135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61135#issuecomment-528110132
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kubeadm is already in Nixpkgs in the Kubernetes package. Just no module
support for it yet

On Wed, Sep 4, 2019, 20:56 Sascha Grunert <notifications@github.com> wrote:

> +1 for going with kubeadm. So we could add additional layers on top like
> selecting the networking solution around. I would also replace docker with
> CRI-O, which seems more lightweight. I don’t think that we have to extend
> the scope of kubeadm here, but initially should bring it into nixpkgs. WDYT?
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/61135?email_source=notifications&email_token=AAEZNI2VJZOZQDKHYSH6KQDQIAAGHA5CNFSM4HLQOK52YY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGOD54TNWY#issuecomment-528037595>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAEZNIYPBBTOAUIARALIKQLQIAAGHANCNFSM4HLQOK5Q>
> .
>
