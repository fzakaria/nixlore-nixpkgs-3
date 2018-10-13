From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nheko: mark as insecure
Date: Sat, 13 Oct 2018 05:36:21 +0000
Message-ID: <48281.c429513097@nixpkgs.nixlore.dev>
In-Reply-To: <48281@nixpkgs.nixlore.dev>
References: <48281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48281#issuecomment-429513097
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill OK, so actually I need to withdraw my point about the use-after-free / crashes: I did not notice you took over maintaining it, and thought it was still at the pre-0.5 version I had left it at (never got to redoing the packaging work after the build system changed, and wasn't notified that someone else had done it :)), so I assumed all the things I was seeing in the changelog were still waiting in nixpkgs. As nothing looked too bad it didn't trigger me to spend an afternoon on re-doing the packaging to the new build system, though :'(

Now, unmaintained packages mostly mean that if there's a security vulnerability found we likely won't know about it, so I'd personally stop using it, but… your pick :)
