From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jasmin: init at 2.4
Date: Wed, 06 Nov 2019 13:30:59 +0000
Message-ID: <72855.c550309450@nixpkgs.nixlore.dev>
In-Reply-To: <72855@nixpkgs.nixlore.dev>
References: <72855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72855#issuecomment-550309450
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried it. The hello world example [here](http://jasmin.sourceforge.net/about.html) can be assembled and run like:

```
> ./result/bin/jasmin HelloWorld.jasmin
Generated: HelloWorld.class
> java -cp . HelloWorld
Hello World!
```

I think it'd be cool, to have a test that tests this, using the `test` attribute: https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes
