From: "cpages" <cpages@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa: use buildEnv to join mesa(noglu) and glu
Date: Thu, 28 Mar 2013 07:29:31 +0000
Message-ID: <405.c15571949@nixpkgs.nixlore.dev>
In-Reply-To: <405@nixpkgs.nixlore.dev>
References: <405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405#issuecomment-15571949
X-GitHub-Login: cpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, you do need to rebuild the X stack to test this, I forgot to mention. Now that you have a broken config, you can test which applications don't work and retest after rebuilding X. I saw this problem while doing some stuff with SDL. I noticed that for example xmoto or blackshades wouldn't start with an error similar to what you describe.
