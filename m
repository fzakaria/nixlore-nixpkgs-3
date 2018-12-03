From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.MailSender: init at 0.903
Date: Mon, 03 Dec 2018 18:43:38 +0000
Message-ID: <50933.c443821530@nixpkgs.nixlore.dev>
In-Reply-To: <50933@nixpkgs.nixlore.dev>
References: <50933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50933#issuecomment-443821530
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Module is deprecated so this isn't great but I'm not sure what else to do.

I honestly think writing a patch to use the recommended `Email::Sender` instead and submit it upstream is the better way. Check around other distros, maybe someone wrote it already?
