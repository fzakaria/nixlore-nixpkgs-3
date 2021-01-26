From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: `chktex` cannot find its configuration file
Date: Tue, 26 Jan 2021 22:50:01 +0000
Message-ID: <10377.c767879094@nixpkgs.nixlore.dev>
In-Reply-To: <10377@nixpkgs.nixlore.dev>
References: <10377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10377#issuecomment-767879094
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess I forgot `--pure`. If I include that then it just gives "chktex: command not found". So how do I trigger the issue?
