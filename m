From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openarena: Update link from oa_ded to openarena-server
Date: Tue, 05 Nov 2019 10:01:57 +0000
Message-ID: <72824.c549752392@nixpkgs.nixlore.dev>
In-Reply-To: <72824@nixpkgs.nixlore.dev>
References: <72824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72824#issuecomment-549752392
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm happy with either name. What do you think the systemd unit name should be?

Binary = oa_ded
Unit name = openarena-server

?

On Tue, 5 Nov 2019, at 8:59 PM, Kevin Cox wrote:
> @tomfitzhenry <https://github.com/tomfitzhenry>

> This preserves the previous behavior. Alternatively we can keep the binary name used in the distribution and update the nixos config and test.

> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub <https://github.com/NixOS/nixpkgs/pull/72824?email_source=notifications&email_token=AAAO6536MYREJ3GJEWX3TGLQSE7X5A5CNFSM4JJAKAMKYY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGOEDCIUDI#issuecomment-549751309>, or unsubscribe <https://github.com/notifications/unsubscribe-auth/AAAO65ZI6MK5FUKTFORQITTQSE7X5ANCNFSM4JJAKAMA>.
