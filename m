From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rename virtualisation.* namespace into virtualization.*
Date: Mon, 07 Jun 2021 11:58:04 +0000
Message-ID: <10723.c855863674@nixpkgs.nixlore.dev>
In-Reply-To: <10723@nixpkgs.nixlore.dev>
References: <10723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10723#issuecomment-855863674
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn’t it be inconsistent to write documentation in two dialects of English?

I can see where this view comes from a _technical_ viewpoint, but I feel like it causes needless frustration regardless of having one “chosen” from a language and linguistic viewpoint. Being in a country where English is a second language and gap-year international teachers, I speak with frustrated student about having spelling marked wrong each year based arbitrarily on the teacher's country of origin. I understand the compiler doesn’t care and it just sees a key it wants satisfied, but it _feels_ like the compiler is telling me I’m using English wrong when it’s not. (keyword: feels). Does the feeling user’s get using the language matter??

>  e.g. `* { color: red; colour: blue; }`

I would expect  `colour: blue` to be chosen because the concept of “alias” would have a special privilege where it literally means the same thing, not just `let color = colour`. It would also prevent `color` being used for one thing and `colour` being used for something different … where `* { color: red; color: blue; }` means `blue` just as much as `* { color: red; colour: blue; }` should also mean `blue`.
