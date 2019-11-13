From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python.pkgs.tensorflow: 1.14.0 -> 1.15.0
Date: Wed, 13 Nov 2019 17:25:11 +0000
Message-ID: <71282.c553506173@nixpkgs.nixlore.dev>
In-Reply-To: <71282@nixpkgs.nixlore.dev>
References: <71282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71282#issuecomment-553506173
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh: the default cudtoolkit is 9. Which this does compile fine for. Fixing
for cuda 10 can wait :) definitely not a merge blocker

On Wed, Nov 13, 2019, 8:11 AM Timo Kaufmann <notifications@github.com>
wrote:

> Merging now, since this has been broken on master for so long. Any fixups
> can be made in followup PRs. For example, python2 is still broken. It's
> probably not too difficult to fix, but I don't plan to invest more time in
> this for now.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/71282?email_source=notifications&email_token=AAAIMDN2JQ4VBWBDTZL7JJLQTQRKTA5CNFSM4JBYKW7KYY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGOED6VF6Y#issuecomment-553472763>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAAIMDOM6T7JHJPYZFZ5BBDQTQRKTANCNFSM4JBYKW7A>
> .
>
