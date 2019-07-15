From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ensure coc extension plugins work out of the box
Date: Mon, 15 Jul 2019 22:20:21 +0000
Message-ID: <64560.c511591608@nixpkgs.nixlore.dev>
In-Reply-To: <64560@nixpkgs.nixlore.dev>
References: <64560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64560#issuecomment-511591608
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the response @timokau. I am using the native Vim packages mechanism.
> 
> I quickly skimmed that issue and the comments, though I'm not sure what this means for me. Is there a workaround, or am I out of luck until the issue is resolved?
> 
> (If it's not a simple answer, and the linked issue and comments contain the information I'm looking for, feel free to just say: "dude, it's all in that issue, just actually read it carefully" stuck_out_tongue)

Sorry, should've been more clear. Unfortunately there currently is no easy workaround for native plugins. It means that sometimes the plugin will just load in the wrong order and override each other. The "workaround" is to use a different mechanism (like vim-plug, pathogen) for those plugins or manage runtimepath manually.

But if that didn't fix your problem, its probably due to something else.
