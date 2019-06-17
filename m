From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sagemath8.6 inotebook cannot load jmol
Date: Mon, 17 Jun 2019 20:14:28 +0000
Message-ID: <62736.c502833759@nixpkgs.nixlore.dev>
In-Reply-To: <62736@nixpkgs.nixlore.dev>
References: <62736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62736#issuecomment-502833759
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Its supposed to be included by default, but it didn't work. The interactive parts of sage are a bit under-tested (while everything else is over-tested). https://github.com/NixOS/nixpkgs/pull/63375 will fix that. Backport in https://github.com/NixOS/nixpkgs/pull/63376.
