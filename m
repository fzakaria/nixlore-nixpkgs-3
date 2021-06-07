From: "lietu" <lietu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rename virtualisation.* namespace into virtualization.*
Date: Mon, 07 Jun 2021 12:17:40 +0000
Message-ID: <10723.c855876121@nixpkgs.nixlore.dev>
In-Reply-To: <10723@nixpkgs.nixlore.dev>
References: <10723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10723#issuecomment-855876121
X-GitHub-Login: lietu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Wouldn't it be inconsistent to write documentation in two dialects of English?

I'm not sure where you think I'm suggesting that, I'm specifically saying that ALIASING would lead to that issue - since both are correct, two different people will choose to write their blog posts etc. using different dialects, end users will see both of them and be confused as to which is correct.

> I understand the compiler doesn't care and it just sees a key it wants satisfied, but it feels like the compiler is telling me I'm using English wrong when it's not. (key word: feels). Does the feeling user's get using the language matter??

Honestly in this regard there's little that can be said except "tough luck", considering most of the software world has settled on American English and that's what you HAVE TO use to get by. It's incredibly rare that something actually forces British English on you like Nix does.

Once we all come up with good ways to solve the aliasing/automatic conversion between the languages then things might be better, but then the issue will not be limited to just `z` vs `s` and `-our` vs `-or` but people will want to write their CSS in French and Chinese as well, which is equally valid/invalid - if you allow one alias then why not multiple, and then we come up with conflicting words in different languages and who gets priority 😄 .. in which case I'd probably go for principle of least astonishment again and just use American English and nothing else.
