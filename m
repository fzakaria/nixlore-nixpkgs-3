From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GPG: No pinentry
Date: Thu, 01 Oct 2020 10:56:23 +0000
Message-ID: <35464.c702055535@nixpkgs.nixlore.dev>
In-Reply-To: <35464@nixpkgs.nixlore.dev>
References: <35464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35464#issuecomment-702055535
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I haven't set programs.gnupg.agent.enable = true

Ok, that's what I was asking. 

> I wasn't aware that gpg required a gpg-agent so I didn't look that up in the nixos options.

No, it's not, or at least it's shouldn't be.

Since I'm using that module myself I'm not sure, I'll have to try it out.
In any case gnupg is built with pinentry (pinentry-gtk I think) support so it should work. However I'm not sure about setting the pinentry-program from the configuration.
