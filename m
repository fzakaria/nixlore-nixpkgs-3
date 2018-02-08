From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pybase64: init at 0.2.1
Date: Thu, 08 Feb 2018 09:04:41 +0000
Message-ID: <34589.c364046482@nixpkgs.nixlore.dev>
In-Reply-To: <34589@nixpkgs.nixlore.dev>
References: <34589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34589#issuecomment-364046482
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this case we’d have to test the resulting binary manually right?
As I mentioned we could try if pypi2nix actually fixes these issues, however I can’t have a look at this before the next weekend %)

> On 8. Feb 2018, at 9:36 AM, Robert Schütz <notifications@github.com> wrote:
>
> I think the best solution would be to just disable tests completely. Even when up-/downgrading pytest, I have to disable about half of the tests.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub, or mute the thread.
>
