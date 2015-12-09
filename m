From: "ktosiek" <ktosiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Extract the names of the authors from the git log
Date: Wed, 09 Dec 2015 07:01:20 +0000
Message-ID: <11557.c163135595@nixpkgs.nixlore.dev>
In-Reply-To: <11557@nixpkgs.nixlore.dev>
References: <11557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11557#issuecomment-163135595
X-GitHub-Login: ktosiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it really about legal weight? The whole discussion started with wanting to enable a Google employee to contribute to nixpkgs while still meeting their contractual obligations/company guidelines.

I think the important questions are:
1. What requirements do other companies have when it comes to visibility of their contributions?
2. Which of those requirements we want to fulfill?

Authors file doesn't sound like a huge maintenance burden, so if it helps people to contribute on company time it seems beneficial :-)
And it would be much more explicit than just extracting authors from git (saying "X Y for company A, company B, and outside" or something like that).

Dnia 9 grudnia 2015 07:14:32 CET, Daniel Peebles notifications@github.com napisał(a):

> Why does a manually updated (and often outdated) static file in the
> repository carry more (perceived) legal weight than a simple script
> that can generate such a list?
> 
> ---
> 
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/11557#issuecomment-163121720

## 

Wysłane za pomocą K-9 Mail.
