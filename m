From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Let the postfix package to use be customized
Date: Fri, 22 Apr 2016 15:15:29 +0000
Message-ID: <14101.c213468830@nixpkgs.nixlore.dev>
In-Reply-To: <14101@nixpkgs.nixlore.dev>
References: <14101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14101#issuecomment-213468830
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A special `package` option for Postfix seems unnecessary to me. The same effect can be achieved with overrides, i.e. https://github.com/NixOS/nixpkgs/issues/14097#issue-142231484.
