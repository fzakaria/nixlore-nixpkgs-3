From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxc and taskwarrior use deprecated 'have' command from bash-completion package
Date: Fri, 01 Jan 2016 14:07:56 +0000
Message-ID: <9616.c168308973@nixpkgs.nixlore.dev>
In-Reply-To: <9616@nixpkgs.nixlore.dev>
References: <9616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9616#issuecomment-168308973
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Temporarily removing 'lxc' stopped the "have" problem. The "grep" issue came from 'taskwarrior' completion script.
