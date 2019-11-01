From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/ceph: Rename old ceph test and add new multi-node test
Date: Fri, 01 Nov 2019 19:43:43 +0000
Message-ID: <72094.c548925624@nixpkgs.nixlore.dev>
In-Reply-To: <72094@nixpkgs.nixlore.dev>
References: <72094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72094#issuecomment-548925624
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm happy to merge this as is. Bluestore should probably be supported in
the module directly and then added to the tests rather than increasing the
scope of this pr. Unless you feel differently @lejonet? :)

On Fri, Nov 1, 2019, 15:42 Florian Klink <notifications@github.com> wrote:

> Thanks! Can we add some bluestore OSDs in the test too?
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/72094?email_source=notifications&email_token=AABVRYVDH3NOHVTPSVMPNJLQRQ565A5CNFSM4JFR2ITKYY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGOEC3DWNQ#issuecomment-548813622>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AABVRYWE3KYSIKQS6PVMERTQRQ565ANCNFSM4JFR2ITA>
> .
>
