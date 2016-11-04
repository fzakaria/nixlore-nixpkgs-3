From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudnn5_cudatoolkit80: adding to main repo
Date: Fri, 04 Nov 2016 10:08:20 +0000
Message-ID: <20132.c258389484@nixpkgs.nixlore.dev>
In-Reply-To: <20132@nixpkgs.nixlore.dev>
References: <20132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20132#issuecomment-258389484
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh this seems to be failing. Travis CI says it's because the log file has exceeded 4 MB. This file is effectively identical to the previously provided file for a previous version of this package.
Do you know any next steps?
Is this because this relates to the fact that you must download this package from Nvidia before attempting to install?

This failure only seems to happen on NixOS.
