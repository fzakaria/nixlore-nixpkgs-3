From: "macalinao" <macalinao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cypress: init at 3.2.0
Date: Mon, 01 Apr 2019 04:43:55 +0000
Message-ID: <58423.c478433716@nixpkgs.nixlore.dev>
In-Reply-To: <58423@nixpkgs.nixlore.dev>
References: <58423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58423#issuecomment-478433716
X-GitHub-Login: macalinao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes it works with Electron. I can also confirm the same error happens when
using Chromium.
On Sun, Mar 31, 2019 at 21:18 Acyuta <notifications@github.com> wrote:

> Yes, I am getting the same error. Unfortunately I believe is a Cypress
> issue. I discovered it last Friday, when I last tested right after my push
> and got the error.
> Try switching the browser to Electron and let me know if you still have
> the issue.
> Unfortunately if We don't figure this out before this package is to be
> merged, I'll need to downgrade to Cypress 3.1.5, which worked just fine.
> I have created a ticket
> <https://github.com/cypress-io/cypress/issues/3852> in Cypress to see if
> they can help.
> @thorstenweber83 <https://github.com/thorstenweber83> and @erosennin
> <https://github.com/erosennin>, you guys are far more experience than me,
> would you kindly take a look and see if something might have changed from
> 3.1.5 => 3.2.0 that we need to address when unpacking/unzipping and linking
> the contents of the deb package from Cypress?
> Thanks
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/58423#issuecomment-478429938>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAYfb1eLapTDurJMgFhfveUVl2RHIkzAks5vcYilgaJpZM4cM5cT>
> .
>
