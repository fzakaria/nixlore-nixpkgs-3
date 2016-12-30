From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSUserEnv: Create a setuid wrapper
Date: Fri, 30 Dec 2016 11:28:20 +0000
Message-ID: <21387.c269761269@nixpkgs.nixlore.dev>
In-Reply-To: <21387@nixpkgs.nixlore.dev>
References: <21387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21387#issuecomment-269761269
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's leave it as is then. For the record: I don't believe that stub is an inherently bad idea, but that it's much more hard to write securely than to disable this restriction altogether while exposing nearly the same things. In other words, if someone writes such a stub and claims that it's secure (and we agree) I'll merge. 
-- 
Nikolay.
