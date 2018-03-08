From: "limeytexan" <limeytexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages.Mail-Sendmail: init at 0.80
Date: Thu, 08 Mar 2018 11:41:50 +0000
Message-ID: <35223.c371463630@nixpkgs.nixlore.dev>
In-Reply-To: <35223@nixpkgs.nixlore.dev>
References: <35223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35223#issuecomment-371463630
X-GitHub-Login: limeytexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I am a new to nixpkgs and curious about how PRs are scheduled for
processing. The first batch of PRs that I submitted went very quickly, but
I've got two PRs that now seem to be stuck - do you have any advice on how
to un-stick them?

   - https://github.com/NixOS/nixpkgs/pull/36379 - a very similar patch to
   perlPackages.Socket to the one that you did, simply removes another test
   that fails in a sandbox because of network reasons
   - https://github.com/NixOS/nixpkgs/pull/36117 - my perlPackages.POE
   patch that replaces my previous PR
   <https://github.com/NixOS/nixpkgs/pull/35218> which tried to add support
   for multiple modules at once

Many thanks!
--
- Michael

On Wed, Feb 28, 2018 at 10:47 AM, Jörg Thalheim <notifications@github.com>
wrote:

> I fixed perlPackages.Socket here: fd0a32e
> <https://github.com/NixOS/nixpkgs/commit/fd0a32e510dbd3a15de22b0c3f82e11ad2fab28e>
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/35223#issuecomment-369201205>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AiwngkqBbEqecoeTSfBHtmlRMZUAO4Vvks5tZS63gaJpZM4SMDnC>
> .
>
