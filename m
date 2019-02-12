From: "AMDphreak" <AMDphreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Set `allowUnfree = true` by default and change name
Date: Tue, 12 Feb 2019 06:15:15 +0000
Message-ID: <55616.c462630527@nixpkgs.nixlore.dev>
In-Reply-To: <55616@nixpkgs.nixlore.dev>
References: <55616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55616#issuecomment-462630527
X-GitHub-Login: AMDphreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem is that there are different contexts that use different configurations. Making sure you enabled unfree software in the correct context is easy — installation works. Making sure you have disabled unfree software in all contexts is more complicated.
> 
> (Search not working by default is indeed a legitimate bug)

Really I have no idea what your'e trying to say. If you are trying to say that the defaults are easier to program, and you say that making sure you have disabled unfree software in all contexts is more complicated, then you have contradicted your own argument.

Free software is a subset of all software. This is about getting out of the way of the user so the user can access what they need when they need it without undue process. `allowUnfree` is a twisted version of a security feature. If you don't like unfree software, then don't use it, but don't push that decision onto every other newcomer's machine.

Honestly I can't even believe there are people arguing against this obvious fix. It's nuts.
