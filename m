From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh info files not linked to info directory
Date: Fri, 11 Mar 2016 15:03:55 +0000
Message-ID: <13753.c195403442@nixpkgs.nixlore.dev>
In-Reply-To: <13753@nixpkgs.nixlore.dev>
References: <13753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13753#issuecomment-195403442
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of https://github.com/NixOS/nixpkgs/pull/9326 the `dir` file will be auto generated for system profiles. It however won't be generated for user profiles. If you're on NixOS adding `zsh` to your system packages should do the job. If you're not here is a workaround https://github.com/NixOS/nixpkgs/issues/3030.
