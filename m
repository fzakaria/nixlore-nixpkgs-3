From: "jpgu-epam" <jpgu-epam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesos: Fix insecure Maven domain
Date: Tue, 28 Jan 2020 12:30:56 +0000
Message-ID: <78703.c579223189@nixpkgs.nixlore.dev>
In-Reply-To: <78703@nixpkgs.nixlore.dev>
References: <78703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78703#issuecomment-579223189
X-GitHub-Login: jpgu-epam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jpgu-epam why not simply change `http` to `https`? Would be a better fix in the long run.

I agree with you but I don't know what this can affects, because why wasn't it over https already?

My guess here is we are trying to include those environments without https support.
