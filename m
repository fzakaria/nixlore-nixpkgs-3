From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: move licenseAccepted condition to androidsdk
Date: Wed, 30 Jan 2019 09:46:50 +0000
Message-ID: <54915.c458879506@nixpkgs.nixlore.dev>
In-Reply-To: <54915@nixpkgs.nixlore.dev>
References: <54915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54915#issuecomment-458879506
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's fine with me to change the policy, but I'm not sure about the legal
implications. Most of the Android SDK plugins are also subject to a
proprietrary EULA, although the EULA also states that if an open source
license applies that will take precedence. The reason why this check is for
everything Android SDK related, is because most plugins now have a
complicated EULA.

On Wed, Jan 30, 2019 at 8:53 AM Jörg Thalheim <notifications@github.com>
wrote:

> *@Mic92* approved this pull request.
>
> —
> You are receiving this because your review was requested.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/54915#pullrequestreview-197940449>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/ABGY90x_WIdXrLrPLkiBT62eqZnzE215ks5vIU9sgaJpZM4aZUI8>
> .
>
