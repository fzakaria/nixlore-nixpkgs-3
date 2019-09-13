From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tesseract does not compile anymore
Date: Fri, 13 Sep 2019 17:44:19 +0000
Message-ID: <68683.c531329123@nixpkgs.nixlore.dev>
In-Reply-To: <68683@nixpkgs.nixlore.dev>
References: <68683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68683#issuecomment-531329123
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that's what I realised after going more into details, that's why I tried to edit my declaration.

Thanks a lot !
--
tobiasBora

Le 13 septembre 2019 19:17:52 GMT+02:00, Daniel Fullmer <notifications@github.com> a écrit :
>@tobiasBora This is a `k2pdfopt` specific issue. As far as I know,
>`tesseract` used elsewhere in nixpkgs is working.  `k2pdfopt` seems to
>require a bunch of changes to its dependencies in a way that is hard to
>maintain.  I'll try to fix it this weekend.
>
>--
>You are receiving this because you were mentioned.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/issues/68683#issuecomment-531320391
