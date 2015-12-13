From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox lacks /share/applications/
Date: Sun, 13 Dec 2015 11:50:21 +0000
Message-ID: <11588.c164251639@nixpkgs.nixlore.dev>
In-Reply-To: <11588@nixpkgs.nixlore.dev>
References: <11588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11588#issuecomment-164251639
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the rule might be:
Wrappers which introduce plugins but are not necessarily needed for the application to actually "work" (including .desktop shortcuts and things) might be called `app-with-plugins`, with App being just `app`.
Wrappers which are needed for application to work might be called `app`, and App `app-original`.
