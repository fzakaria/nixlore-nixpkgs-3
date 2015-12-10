From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Extract the names of the authors from the git log
Date: Thu, 10 Dec 2015 17:18:47 +0000
Message-ID: <11557.c163692375@nixpkgs.nixlore.dev>
In-Reply-To: <11557@nixpkgs.nixlore.dev>
References: <11557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11557#issuecomment-163692375
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know. Are you aware of any legal precedent where .git was show to be sufficient? If you have, I might be able to use that to maybe get this waived.

Sadly I have none hopefully @silverhook can help us with this. Just for my understanding it should be enough (which actually means nothing :( ). If you add copyright information to a pdf file you can only read it with the same technique you need to access the content. If you clone a git repo you can access the information through the same tool—git.

If you download a snapshot from github (not from nixos.org which then should include the generated authors list) there still would be instructions in the authors file on where to find them/how to generate them.

Further you always own your copyright even without telling someone. At least no one can steal stuff this way from you. The original source + official distributions would contain the notice. The License itself just says that you shouldn't remove the notice in the license file (what doesn't happen with github snapshots).

> That's pretty much the proposal of this PR.

I think this is the right thing to do as long as we agree on a way to do this :-)

@eduarrrd It's great to discuss this and this should be handled some way. I am not against google we should however agree to a solution that is best for our team of contributors and not for any company. That was my intention when I wrote the first few lines of my previous post. For your particular google problem you might be best of to ask someone at google for permission.
