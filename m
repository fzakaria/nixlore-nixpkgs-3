From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libinput synaptics like configuration support
Date: Mon, 18 Jan 2016 07:58:15 +0000
Message-ID: <9920.c172455606@nixpkgs.nixlore.dev>
In-Reply-To: <9920@nixpkgs.nixlore.dev>
References: <9920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9920#issuecomment-172455606
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was just and idea. You (the implementers) should know better than me whether it's feasible (or worth their time).

> if we get in this now, and somehow mark it unstable/tentative

Yeah, well, I don't know how to do that, and I think it would be useful in general to have a means to mark some parts of our "interfaces" as unstable/tentative, meaning they can change without providing backward compatibility. IIRC we were discussing these problems on the case of NixUP after NixCon, as without people using the "interfaces" it's harder to improve them.
