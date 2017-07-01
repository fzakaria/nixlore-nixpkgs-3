From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualenvwrapper hurts the $PATH
Date: Sat, 01 Jul 2017 08:12:48 +0000
Message-ID: <26982.c312418452@nixpkgs.nixlore.dev>
In-Reply-To: <26982@nixpkgs.nixlore.dev>
References: <26982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26982#issuecomment-312418452
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mickk-on-cpp  You want it to work such that some plugin works, right? That means you want certain semantics. In particular semantics you have failed to articulate for the general case. I know what you want to happen in case of `gcc` and it would be easy to fix that in some script that's sourced after ` virtualenvwrapper.sh`.

However, there might be another user who wants to have the semantics as they are today. Both are valid semantics and there is no reason why your example should fall within the default semantics. 

So, while there are ad hoc changes to fix this; it's not obvious that such changes would not result in someone else complaining about the new behaviour, which is why any such fix should be based on the documentation of the semantics of the projects involved. 

No such case has been made in my opinion and as such there is no point in discussing this further. 

Please, do not be alarmed, since I am just another user, and you can hope that people with commit access have another opinion.
