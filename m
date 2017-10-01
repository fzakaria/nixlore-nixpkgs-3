From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: graphite crashes on nixos-17.09
Date: Sun, 01 Oct 2017 22:47:59 +0000
Message-ID: <29961.c333412604@nixpkgs.nixlore.dev>
In-Reply-To: <29961@nixpkgs.nixlore.dev>
References: <29961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29961#issuecomment-333412604
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@makefu thanks the `django.setup()` did the trick!

I've now [managed](https://github.com/NixOS/nixpkgs/compare/release-17.09...LumiGuide:graphite-1.0.2_nixos-17.09-small) to successfully start graphiteWeb. 

The only problem remaining is that graphiteWeb is returning 404s for static files.

@rickynils @offlinehacker @makefu any idea how to fix that?
