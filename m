From: "pithuene" <pithuene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmake default install prefix is wrong
Date: Thu, 29 Sep 2022 18:25:25 +0000
Message-ID: <24215.c1262659202@nixpkgs.nixlore.dev>
In-Reply-To: <24215@nixpkgs.nixlore.dev>
References: <24215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24215#issuecomment-1262659202
X-GitHub-Login: pithuene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @smasher164!
Just hit this issue while creating a new Flutter project and this if condition is present in the default linux build configuration.
Removing it fixed my issue :+1:
